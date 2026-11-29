[← 29. TP final](29-tp-final.md) · [Sommaire](../README.md)

---

# Corrigés des scénarios de panne — TP final

À lire **après** avoir cherché soi-même. Chaque scénario se répare en quelques minutes sur les VM du chapitre 29.

## Scénario 1 — Le LAN ne sort plus sur Internet

**Symptôme**

Depuis `cli-lan` : `ping 192.168.56.1` fonctionne, mais `ping 1.1.1.1` échoue. Depuis `srv-gw`, `ping 1.1.1.1` fonctionne.

**Diagnostic**

```bash
sysctl net.ipv4.ip_forward                 # net.ipv4.ip_forward = 0
sudo nft list table ip nat | grep masquerade   # aucune sortie
```

**Cause**

Le forward IPv4 a été désactivé (redémarrage, fichier sysctl supprimé ou valeur remise à 0). Le pare-feu peut être correct, cela ne suffit pas : le noyau refuse de transmettre les paquets entre les deux cartes.

**Correction**

```bash
echo 'net.ipv4.ip_forward=1' | sudo tee /etc/sysctl.d/99-routeur.conf
sudo sysctl --system
sudo systemctl restart nftables
sysctl net.ipv4.ip_forward                 # doit afficher 1
```

**Vérification**

```bash
ping -c 3 1.1.1.1                          # depuis cli-lan
./verifier-tp.sh client
```

## Scénario 2 — FTP se connecte mais `ls` bloque

**Symptôme**

`lftp -u ftpuser ftp://ftp.tp.lan` affiche le prompt, mais `ls` reste figé puis échoue avec un timeout.

**Diagnostic**

```bash
lftp -d -u ftpuser ftp://ftp.tp.lan        # montre la commande PASV envoyée
sudo ss -tulpn | grep vsftpd               # vsftpd écoute bien sur 40000-40100
sudo nft list ruleset | grep 40000         # aucune règle
```

**Cause**

La plage de ports passifs autorisée dans nftables ne correspond pas à celle de `vsftpd.conf` (ou la règle a été supprimée). La connexion de contrôle sur le port 21 passe, mais le canal de données est bloqué.

**Correction**

Aligner les deux configurations :

```text
# /etc/vsftpd.conf
pasv_min_port=40000
pasv_max_port=40100
pasv_address=192.168.56.1
```

```nft
# dans /etc/nftables.conf, chain input
iif $LAN tcp dport 40000-40100 accept
```

```bash
sudo systemctl restart vsftpd
sudo nft -c -f /etc/nftables.conf && sudo systemctl restart nftables
```

**Vérification**

```bash
lftp -u ftpuser ftp://ftp.tp.lan
lftp> ls
```

## Scénario 3 — Le DNS local ne répond plus

**Symptôme**

`dig @192.168.56.1 routeur.tp.lan` expire. Les autres services du LAN fonctionnent.

**Diagnostic**

```bash
journalctl -u dnsmasq -n 30                # « Address already in use »
sudo ss -tulpn | grep ':53'                # systemd-resolved occupe le port 53
```

**Cause**

`systemd-resolved` a été réactivé (ou jamais désactivé) et occupe le port 53. `dnsmasq` ne peut pas s'y lier, donc ni le DHCP ni le DNS local ne répondent correctement.

**Correction**

```bash
sudo systemctl disable --now systemd-resolved
printf 'nameserver 1.1.1.1\nnameserver 9.9.9.9\n' | sudo tee /etc/resolv.conf
sudo systemctl restart dnsmasq
sudo ss -tulpn | grep ':53'                # dnsmasq uniquement
```

**Vérification**

```bash
dig @192.168.56.1 routeur.tp.lan           # 192.168.56.1
dig @192.168.56.1 example.org              # résolution externe
./verifier-tp.sh client
```

---

[← 29. TP final](29-tp-final.md) · [Sommaire](../README.md)
