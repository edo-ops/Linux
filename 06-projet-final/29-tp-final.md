[← 28. Pour aller plus loin](../05-reference-pratique/28-aller-plus-loin.md) · [Sommaire](../README.md) · [Corrigés des pannes](corriges-pannes.md)

---

# 29. TP final — Serveur routeur et services LAN

## 29.1 Objectif

Construire un serveur Linux qui fait **routeur/passerelle** pour un réseau local, et fournit à une seconde machine les services **DHCP, DNS, LDAP, FTP**, le tout protégé par un **pare-feu**. Ce TP synthétise les chapitres 9, 10, 13, 17 à 23.

```text
                    Internet / réseau hôte
                    192.168.1.0/24 (WAN)
                             │
                        ┌────┴────┐
                        │ ens18   │  DHCP client (ex. 192.168.1.50)
                        │         │
                        │ srv-gw  │  Debian/Ubuntu, 2 cartes réseau
                        │ ens19   │  192.168.56.1/24 (LAN)
                        └────┬────┘
                             │  Réseau interne « LAN-TP »
                             │  192.168.56.0/24
                        ┌────┴────┐
                        │ cli-lan │  client DHCP + DNS + LDAP + FTP
                        └─────────┘
```

| Machine | Rôle | Réseaux |
|---|---|---|
| `srv-gw` | Routeur, NAT, DHCP, DNS, LDAP, FTP, pare-feu | WAN (adaptateur NAT/ponté) + LAN (réseau interne) |
| `cli-lan` | Client de validation | LAN uniquement |
| Hôte | Administration via SSH | WAN |

> ⚠️ Travaillez sur des **VM jetables**. Le pare-feu peut couper votre accès SSH : gardez une console ouverte et ajoutez votre IP d'administration avant d'appliquer la politique `drop`.

## 29.2 Prérequis

- VirtualBox, VMware ou `libvirt` avec deux réseaux : un NAT/ponté (WAN) et un réseau interne (LAN).
- Deux VM Debian/Ubuntu Server, avec accès `sudo`.
- Adaptez les noms d'interfaces (`ip -br link`) : ci-dessous `ens18` = WAN, `ens19` = LAN.
- Paquets nécessaires : `dnsmasq`, `slapd`, `ldap-utils`, `vsftpd`, `nftables`, `sssd`, `sssd-tools`, `libnss-sss`, `libpam-sss`, `lftp`, `dnsutils`.

## 29.3 Étape 1 — Adressage et routage du serveur

Sur `srv-gw`, configuration Debian avec **ifupdown** (`/etc/network/interfaces`) :

```text
source /etc/network/interfaces.d/*

auto lo
iface lo inet loopback

# WAN : adresse obtenue par DHCP (la passerelle vient du routeur upstream)
allow-hotplug ens18
iface ens18 inet dhcp

# LAN : adresse fixe, AUCUNE passerelle ici
auto ens19
iface ens19 inet static
    address 192.168.56.1/24
```

```bash
sudo apt install -y ifupdown          # si absent d'une installation minimale
sudo ifup ens18
sudo ifup ens19
# ou, si les interfaces sont déjà déclarées et actives :
sudo systemctl restart networking

ip -br addr                           # vérifier les deux adresses
ip route                              # la route par défaut doit passer par ens18
```

> Une seule interface doit porter la passerelle par défaut : ici c'est `ens18` (DHCP). Ne mettez **pas** de `gateway` sur `ens19` — le serveur est lui-même la passerelle du LAN. Si vous souhaitez des serveurs DNS fixes pour le serveur lui-même, installez `resolvconf` et ajoutez `dns-nameservers 1.1.1.1 9.9.9.9` sous `iface ens18 inet dhcp`.

Variante **Netplan sur Debian** (si vous préférez YAML) :

```bash
sudo apt install -y netplan.io
```

`/etc/netplan/01-reseau.yaml` :

```yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    ens18:                 # WAN
      dhcp4: true
    ens19:                 # LAN
      dhcp4: false
      addresses: [192.168.56.1/24]
```

```bash
sudo netplan try && sudo netplan apply
```

N'utilisez **pas** en même temps ifupdown et Netplan pour les mêmes interfaces : commentez les entrées correspondantes dans `/etc/network/interfaces` avant de passer à Netplan.

Activez le **forwarding IPv4** (sinon le serveur ne routera jamais entre ses deux cartes) :

```bash
echo 'net.ipv4.ip_forward=1' | sudo tee /etc/sysctl.d/99-routeur.conf
sudo sysctl --system
sysctl net.ipv4.ip_forward     # doit afficher 1
```

## 29.4 Étape 2 — DHCP et DNS avec `dnsmasq`

`dnsmasq` fournit à la fois le DHCP et un DNS récursif/cache avec des noms locaux — idéal pour un petit LAN.

```bash
sudo apt update
sudo apt install -y dnsmasq
sudo systemctl disable --now systemd-resolved   # évite la concurrence sur le port 53
```

`/etc/dnsmasq.d/tp.conf` :

```text
interface=ens19
listen-address=192.168.56.1
bind-interfaces

domain=tp.lan
dhcp-range=192.168.56.100,192.168.56.200,12h
dhcp-option=3,192.168.56.1                     # passerelle = srv-gw
dhcp-option=6,192.168.56.1,1.1.1.1             # DNS local + relais externe
dhcp-option=15,tp.lan                          # suffixe DNS

address=/routeur.tp.lan/192.168.56.1
address=/ldap.tp.lan/192.168.56.1
address=/ftp.tp.lan/192.168.56.1

server=1.1.1.1
server=9.9.9.9
```

```bash
sudo dnsmasq --test                    # valide la syntaxe
sudo systemctl enable --now dnsmasq
sudo ss -tulpn | grep -E ':53|:67'
journalctl -u dnsmasq -n 20
```

Vérification côté client (étape 3) : `dig @192.168.56.1 routeur.tp.lan` doit répondre `192.168.56.1`, et `dig @192.168.56.1 example.org` doit résoudre via le relais.

> Variante « annuaire complet » : remplacer `dnsmasq` par `isc-dhcp-server` + `bind9`. C'est plus lourd, mais utile si vous voulez une vraie zone DNS autoritative avec transferts (AXFR/IXFR).

## 29.5 Étape 3 — Pare-feu et NAT avec nftables

On n'utilise **pas ufw ici** : il gère mal le NAT et le **transfert** entre deux interfaces. Le fichier `/etc/nftables.conf` :

```nft
#!/usr/sbin/nft -f
flush ruleset

define WAN = "ens18"
define LAN = "ens19"
define LAN_NET = 192.168.56.0/24
define FTP_PASSIVE = 40000-40100

table inet filter {
    chain input {
        type filter hook input priority 0; policy drop;
        ct state established,related accept
        ct state invalid drop
        iif lo accept
        ip protocol icmp accept
        ip6 nexthdr icmpv6 accept

        # Administration : à adapter à votre IP d'hôte
        iif $LAN tcp dport 22 accept

        # Services offerts au LAN
        iif $LAN udp dport 67 accept                 # DHCP
        iif $LAN tcp dport 53 accept                 # DNS TCP
        iif $LAN udp dport 53 accept                 # DNS UDP
        iif $LAN tcp dport 389 accept                # LDAP
        iif $LAN tcp dport 21 accept                 # FTP (contrôle)
        iif $LAN tcp dport $FTP_PASSIVE accept       # FTP passif
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
        ct state established,related accept
        ct state invalid drop
        iif $LAN oif $WAN accept                     # LAN → Internet
    }

    chain output {
        type filter hook output priority 0; policy accept;
    }
}

table ip nat {
    chain postrouting {
        type nat hook postrouting priority srcnat; policy accept;
        oif $WAN masquerade                          # NAT sortant
    }
}
```

```bash
sudo nft -c -f /etc/nftables.conf       # contrôle de syntaxe, rien n'est appliqué
sudo systemctl enable --now nftables
sudo nft list ruleset
```

Si vous êtes connecté en SSH via le WAN, ajoutez **avant** `policy drop` une règle `iif $WAN tcp dport 22 ip saddr VOTRE_IP accept`, sinon vous serez déconnecté.

## 29.6 Étape 4 — LDAP avec OpenLDAP

### Serveur

```bash
sudo apt install -y slapd ldap-utils
sudo dpkg-reconfigure slapd
# Domaine : tp.lan  → base dc=tp,dc=lan
# Mot de passe admin : à retenir
```

Créez `users.ldif` (remplacez le hash par celui de `slappasswd -s 'MotdepasseTP'`) :

```ldif
dn: ou=people,dc=tp,dc=lan
objectClass: organizationalUnit
ou: people

dn: uid=tpuser,ou=people,dc=tp,dc=lan
objectClass: inetOrgPerson
objectClass: posixAccount
objectClass: shadowAccount
uid: tpuser
cn: TP User
sn: User
uidNumber: 10001
gidNumber: 10001
homeDirectory: /home/tpuser
loginShell: /bin/bash
userPassword: {SSHA}REMPLACER_PAR_LE_HASH
```

```bash
ldapadd -x -D cn=admin,dc=tp,dc=lan -W -f users.ldif
ldapsearch -x -H ldap://192.168.56.1 -b 'dc=tp,dc=lan' '(uid=tpuser)'
sudo ss -tulpn | grep ':389'
```

### Client (`cli-lan`)

```bash
sudo apt install -y sssd sssd-tools libnss-sss libpam-sss
sudo pam-auth-update --enable mkhomedir
```

`/etc/sssd/sssd.conf` :

```ini
[sssd]
services = nss, pam
config_file_version = 2
domains = tp.lan

[domain/tp.lan]
id_provider = ldap
auth_provider = ldap
ldap_uri = ldap://192.168.56.1
ldap_search_base = dc=tp,dc=lan
ldap_id_use_start_tls = false
cache_credentials = true
enumerate = true
```

```bash
sudo chmod 600 /etc/sssd/sssd.conf
sudo systemctl enable --now sssd
getent passwd tpuser          # doit afficher l'entrée LDAP
id tpuser
su - tpuser                   # connexion avec MotdepasseTP
```

> LDAP simple transmet les mots de passe en clair sur le LAN. En production, activez **StartTLS/LDAPS** et interdisez le ldap:// brut. Ici, la simplification est volontaire pour rester dans le cadre du TP.

## 29.7 Étape 5 — FTP avec `vsftpd`

```bash
sudo apt install -y vsftpd
sudo useradd -m -s /bin/bash ftpuser
sudo passwd ftpuser
```

`/etc/vsftpd.conf` (remplacez le fichier d'origine) :

```text
listen=YES
listen_ipv6=NO
anonymous_enable=NO
local_enable=YES
write_enable=YES
local_umask=022
chroot_local_user=YES
allow_writeable_chroot=YES
pasv_enable=YES
pasv_min_port=40000
pasv_max_port=40100
pasv_address=192.168.56.1
```

```bash
sudo systemctl enable --now vsftpd
sudo ss -tulpn | grep -E ':21|:40000'
```

Test depuis `cli-lan` :

```bash
sudo apt install -y lftp
lftp -u ftpuser ftp://ftp.tp.lan
lftp> put /etc/hostname
lftp> ls
lftp> quit
```

Les ports passifs `40000-40100` sont **déjà autorisés** par la règle nftables de l'étape 3. Le FTP est en clair : pour un vrai serveur, préférez **SFTP** (port 22) ou **FTPS** (990 + TLS).

## 29.8 Étape 6 — Durcissement et service complémentaires

À faire sur `srv-gw` avant de considérer le TP terminé :

```bash
# SSH par clé uniquement (voir §18.5)
sudo apt install -y unattended-upgrades
sudo dpkg-reconfigure --priority=low unattended-upgrades

# Horloge (LDAP, logs, certificats)
sudo timedatectl set-timezone Europe/Paris
timedatectl

# Journaux et audit des connexions
journalctl -b -p warning
sudo lastb -n 10
```

Options bonus (au choix) :

- **NTP serveur** (`chrony`) pour synchroniser aussi `cli-lan`.
- **Sauvegardes** de `/etc` et des configurations avec `tar` (chapitre 20) ou `restic`.
- **Monitoring** : `netdata` ou Prometheus + node_exporter (chapitre 22).
- **TLS/StartTLS** pour LDAP et FTPS.
- **IPv6** sur le LAN avec `radvd` (ou `systemd-networkd` si vous avez choisi Netplan).
- **Script de test automatique** qui rejoue la checklist ci-dessous et affiche `OK / ÉCHEC` par service.

## 29.9 Checklist de validation (depuis `cli-lan`)

| Test | Commande | Résultat attendu |
|---|---|---|
| DHCP | `ip -4 addr show` | adresse dans `192.168.56.100-200` |
| Passerelle | `ip route get 1.1.1.1` | `via 192.168.56.1 dev …` |
| Ping passerelle | `ping -c 3 192.168.56.1` | 0 % perte |
| NAT / Internet | `ping -c 3 1.1.1.1` | 0 % perte via `srv-gw` |
| DNS local | `dig @192.168.56.1 routeur.tp.lan` | `192.168.56.1` |
| DNS externe | `dig @192.168.56.1 example.org` | résolution via le relais |
| LDAP | `getent passwd tpuser` puis `su - tpuser` | entrée LDAP, connexion réussie |
| FTP | `lftp -u ftpuser ftp://ftp.tp.lan` | upload/download OK |
| Bail DHCP (sur `srv-gw`) | `cat /var/lib/dnsmasq/dnsmasq.leases` | une ligne avec l'IP de `cli-lan` |
| Pare-feu (sur `srv-gw`) | `sudo nft list ruleset` | policy `drop` + règles du LAN |
| **WAN : LDAP fermé** | depuis l'hôte : `nc -zv IP_WAN 389` | connexion refusée / timeout |
| **WAN : DNS fermé** | depuis l'hôte : `dig @IP_WAN example.org` | timeout |
| **WAN : FTP fermé** | depuis l'hôte : `nc -zv IP_WAN 21` | connexion refusée / timeout |
| Journal | `journalctl -u dnsmasq -u slapd -u vsftpd -n 50` | pas d'erreur bloquante |

Les trois tests **WAN** sont aussi importants que les autres : ils prouvent que les services du LAN ne sont pas exposés à l'extérieur. Remplacez `IP_WAN` par l'adresse de `ens18`.

Un script de vérification est fourni dans [`verifier-tp.sh`](verifier-tp.sh) :

```bash
./verifier-tp.sh client                 # sur cli-lan
sudo ./verifier-tp.sh server            # sur srv-gw
./verifier-tp.sh wan 192.168.1.50       # depuis l'hôte / le WAN
```

Il affiche `OK` ou `ÉCHEC` par contrôle et termine avec un code non nul si quelque chose manque. Il ne remplace pas le test manuel de transfert FTP (`put`/`get`), mais il couvre l'essentiel de la checklist.

## 29.10 Livrables attendus

1. Un **schéma** de la topologie avec les adresses IP et les noms d'interfaces.
2. Les **fichiers de configuration** commentés : `/etc/network/interfaces` (ou Netplan), `sysctl`, dnsmasq, nftables, slapd/LDIF, sssd, vsftpd.
3. Un **compte rendu des tests** (commandes + sorties) en suivant la checklist.
4. Une **section incidents** : ce qui a cassé, pourquoi, comment vous avez réparé (ex. oubli de `ip_forward`, SSH bloqué par le pare-feu, ports passifs FTP non ouverts).
5. Une piste d'amélioration justifiée (StartTLS, monitoring, sauvegardes, IPv6…).

## 29.11 Dépannage rapide

| Symptôme | Cause probable | Vérification |
|---|---|---|
| `cli-lan` n'obtient pas d'IP | dnsmasq sur la mauvaise interface ou UDP/67 bloqué | `journalctl -u dnsmasq`, `sudo nft list ruleset` |
| Ping du LAN OK, Internet KO | `ip_forward` à 0 ou masquerade absent | `sysctl net.ipv4.ip_forward`, `sudo nft list table ip nat` |
| DNS local ne répond pas | `systemd-resolved` occupe le port 53 | `sudo ss -tulpn \| grep :53` |
| `getent passwd tpuser` vide | sssd non démarré ou base LDAP fausse | `systemctl status sssd`, `ldapsearch -x -H ldap://192.168.56.1 -b 'dc=tp,dc=lan'` |
| FTP se connecte mais `ls` bloque | ports passifs non ouverts ou `pasv_address` faux | `lftp -d`, `sudo nft list ruleset` |
| Plus d'accès SSH après nftables | règle input trop stricte | console VM, `iif $WAN tcp dport 22 ip saddr VOTRE_IP accept` |

## 29.12 Scénarios de panne guidés

Une fois le TP validé, cassez volontairement le service trois fois, une panne à la fois, puis réparez sans lire les corrigés. Utilisez [`verifier-tp.sh`](verifier-tp.sh) pour confirmer le retour à la normale.

1. **Routage coupé** — sur `srv-gw` : `sudo sysctl -w net.ipv4.ip_forward=0`. Le LAN doit encore pinguer la passerelle, mais plus Internet. Cherchez du côté du noyau **et** du NAT.
2. **FTP bloqué** — retirez la règle nftables des ports passifs (`40000-40100`) et rechargez le pare-feu. La connexion au port 21 réussit, mais `ls` bloque.
3. **DNS occupé** — relancez `systemd-resolved` sur `srv-gw`. `dig @192.168.56.1 routeur.tp.lan` doit expirer ; regardez qui écoute sur le port 53.

Les diagnostic, correction et vérification détaillés sont dans [`corriges-pannes.md`](corriges-pannes.md). Notez dans votre compte rendu la cause réelle et la commande qui a rétabli le service : c'est souvent là que l'on apprend le plus.

---

[← 28. Pour aller plus loin](../05-reference-pratique/28-aller-plus-loin.md) · [Sommaire](../README.md) · [Corrigés des pannes](corriges-pannes.md)
