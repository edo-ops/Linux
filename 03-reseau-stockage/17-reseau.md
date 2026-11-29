[← 16. Planification de tâches](../02-administration/16-planification.md) · [Sommaire](../README.md) · [18. SSH →](18-ssh.md)

---

# 17. Réseau

## 17.1 Notions rapides

- **Adresse IP** : identifie une interface (IPv4 `192.168.1.10`, IPv6 `fe80::1`).
- **Masque / CIDR** : délimite le réseau (`192.168.1.0/24` = 256 adresses, dont **254 utilisables** : `.0` = réseau et `.255` = broadcast).
- **Passerelle** (*gateway*) : routeur permettant de sortir du réseau local.
- **DNS** : traduit les noms en adresses IP.
- **Port** : identifie un service sur une machine (80 HTTP, 443 HTTPS, 22 SSH, 53 DNS…).
- **TCP** (connecté, fiable) et **UDP** (sans connexion, rapide).

## 17.2 Inspecter la configuration

```bash
ip -br addr              # interfaces et adresses (vue condensée)
ip addr show eth0        # détail d'une interface
ip link                  # état des interfaces
ip route                 # table de routage (« default via … » = passerelle)
ip route get 1.1.1.1     # par où sort-on pour joindre cette adresse ?
ip neigh                 # table ARP / voisins
hostname -I              # adresses IP de la machine
hostnamectl              # nom d'hôte et informations système
cat /etc/resolv.conf     # serveurs DNS utilisés
resolvectl status        # DNS via systemd-resolved
```

> Les anciennes commandes `ifconfig`, `route` et `netstat` sont remplacées par `ip` et `ss`.

## 17.3 Tester la connectivité

```bash
ping -c 4 8.8.8.8            # joignabilité par IP
ping -c 4 example.org        # teste aussi le DNS
traceroute example.org       # chemin parcouru (ou « tracepath »)
mtr example.org              # traceroute + ping en continu
curl -I https://example.org  # en-têtes HTTP seulement
curl -fsSL https://example.org/fichier -o fichier   # télécharger
curl -v --connect-timeout 3 --max-time 5 telnet://hote:22  # test TCP détaillé (si curl supporte telnet)
wget https://example.org/fichier.tar.gz
nc -zv hote 443              # tester un port (paquet « netcat »)
```

## 17.4 DNS

```bash
dig example.org              # requête complète
dig +short example.org       # réponse seule
dig example.org MX           # enregistrements mail
dig @1.1.1.1 example.org     # interroger un serveur précis
dig -x 93.184.216.34         # résolution inverse
host example.org
getent hosts example.org     # résolution telle que la voit le système (inclut /etc/hosts)
```

Le fichier `/etc/hosts` permet des correspondances nom ↔ IP locales, prioritaires sur le DNS.

## 17.5 Connexions et ports en écoute

```bash
sudo ss -tulpn               # ports en écoute (TCP/UDP), avec le processus
ss -tn                       # connexions TCP établies
ss -tn state established '( dport = :443 )'
sudo lsof -i -P -n | grep LISTEN
```

`ss -tulpn` : **t**cp, **u**dp, **l**istening, **p**rocess, **n**umérique. Sans `sudo`, le PID n'apparaît que pour les sockets appartenant à votre utilisateur — utilisez `sudo` pour voir tous les processus.

## 17.6 Configuration persistante

Selon la distribution, la configuration réseau est gérée par :

| Outil | Distributions | Fichiers / commandes |
|---|---|---|
| **ifupdown** | **Debian Server (classique, référence ici)** | `/etc/network/interfaces` → `sudo ifup` / `ifdown`, `systemctl restart networking` |
| **Netplan** | Ubuntu Server ; installable sur Debian (`netplan.io`) | `/etc/netplan/*.yaml` → `sudo netplan apply` (`renderer: networkd`) |
| **NetworkManager** | Debian Desktop, Fedora/RHEL, Ubuntu Desktop | `nmcli`, `nmtui` |
| **systemd-networkd** | Debian (alternative serveur/cloud) | `/etc/systemd/network/*.network` |

Exemple Debian avec **ifupdown** (IP statique sur `eth0`) :

```text
source /etc/network/interfaces.d/*

auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 192.168.1.50/24
    gateway 192.168.1.1
    dns-nameservers 1.1.1.1 9.9.9.9
```

```bash
sudo apt install -y ifupdown resolvconf   # si absents d'une installation minimale
sudo ifdown eth0 && sudo ifup eth0        # ou : sudo systemctl restart networking
ip -br addr show eth0
```

`dns-nameservers` nécessite le paquet `resolvconf` ; sans lui, configurez le résolveur via `/etc/systemd/resolved.conf` ou `/etc/resolv.conf` selon le service utilisé.

Équivalent **Netplan sur Debian** (le renderer `networkd` est recommandé pour rester cohérent avec systemd) :

```bash
sudo apt install -y netplan.io
```

```yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    eth0:
      dhcp4: false
      addresses: [192.168.1.50/24]
      routes:
        - to: default
          via: 192.168.1.1
      nameservers:
        addresses: [1.1.1.1, 9.9.9.9]
```

```bash
sudo netplan try && sudo netplan apply
```

> Ne gérez **pas** la même interface avec ifupdown et Netplan en même temps : commentez les lignes concernées dans `/etc/network/interfaces` avant de passer à Netplan.

Exemple `nmcli` (NetworkManager, surtout sur Desktop) :

```bash
nmcli device status
nmcli connection show
sudo nmcli con mod "Wired" ipv4.method manual ipv4.addresses 192.168.1.50/24 \
     ipv4.gateway 192.168.1.1 ipv4.dns "1.1.1.1"
sudo nmcli con up "Wired"
```

Changement temporaire (perdu au redémarrage) :

```bash
sudo ip addr add 192.168.1.50/24 dev eth0
sudo ip link set eth0 up
```

## 17.7 Pare-feu

**UFW** (Ubuntu / Debian), simple :

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp           # ⚠️ autoriser SSH AVANT d'activer le pare-feu
sudo ufw allow 80,443/tcp
sudo ufw allow from 192.168.1.0/24 to any port 5432
sudo ufw enable
sudo ufw status numbered
sudo ufw delete 3           # ⚠️ supprime la règle n°3 ; les numéros des suivantes se décalent
```

**firewalld** (Red Hat / Fedora) :

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-all
```

Sous le capot, **firewalld** pilote nftables nativement, tandis qu'**UFW** génère des règles iptables (traduites via `iptables-nft` sur les distributions récentes). Dans les deux cas, `sudo nft list ruleset` affiche le résultat — vérifiez-le après chaque modification.

---

[← 16. Planification de tâches](../02-administration/16-planification.md) · [Sommaire](../README.md) · [18. SSH →](18-ssh.md)
