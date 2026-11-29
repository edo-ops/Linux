[← 21. Journaux et logs](21-journaux.md) · [Sommaire](README.md) · [23. Sécurité de base →](23-securite.md)

---

# 22. Surveillance et performances

## 22.1 Les quatre ressources à surveiller

CPU, mémoire, disque (espace et E/S), réseau.

```bash
uptime                 # charge moyenne sur 1, 5 et 15 minutes
nproc                  # nombre de cœurs
free -h                # mémoire et swap
vmstat 2 5             # CPU / mémoire / E/S toutes les 2 s, 5 fois
iostat -xz 2           # E/S par disque (paquet « sysstat »)
top  /  htop           # processus en temps réel
df -h ; du -sh /var/*  # espace disque
iftop  /  nload        # trafic réseau en direct
```

## 22.2 Interpréter

- **Charge moyenne** (`uptime`) : comparez-la au nombre de cœurs. Une charge de 4 sur 4 cœurs, c'est saturé ; sur 16 cœurs, c'est tranquille.
- **Mémoire** (`free -h`) : regardez la colonne **`available`**, pas `free`. Linux utilise la RAM libre comme cache, c'est normal et sain.
- **Swap qui grossit** de façon continue : signe de manque de mémoire.
- **`%wa` élevé** dans `top` : le CPU attend le disque.
- **OOM killer** : quand la mémoire est épuisée, le noyau tue un processus. Vérifiez avec `journalctl -k | grep -i "out of memory"`.

## 22.3 Informations sur le système

```bash
uname -a                  # noyau et architecture
uname -r                  # version du noyau
cat /etc/os-release       # distribution et version
lscpu                     # processeur
lsmem                     # mémoire
lspci ; lsusb             # périphériques PCI et USB
lsmod                     # modules du noyau chargés
timedatectl               # date, fuseau horaire, synchronisation NTP
sudo timedatectl set-timezone Europe/Paris
```

---

[← 21. Journaux et logs](21-journaux.md) · [Sommaire](README.md) · [23. Sécurité de base →](23-securite.md)
