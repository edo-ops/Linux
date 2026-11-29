[← 24. Démarrage du système](24-demarrage.md) · [Sommaire](README.md) · [26. Aide-mémoire →](26-aide-memoire.md)

---

# 25. Méthode de dépannage

## 25.1 Démarche

1. **Reproduire et décrire** le symptôme précisément (message d'erreur exact, heure, ce qui a changé).
2. **Lire les logs** : `journalctl -xe`, `journalctl -u service`, `/var/log/`.
3. **Isoler** : est-ce un problème de réseau, de disque, de permissions, de configuration ?
4. **Formuler une hypothèse** et la tester avec **un seul changement à la fois**.
5. **Documenter** la cause et la solution.

## 25.2 « Mon service ne démarre pas »

```bash
systemctl status monservice
journalctl -u monservice -n 100 --no-pager
sudo nginx -t                          # beaucoup de services ont un test de configuration
ss -tulpn | grep :80                   # le port est-il déjà pris ?
ls -l /chemin/du/fichier               # permissions et propriétaire corrects ?
```

## 25.3 « Je n'ai plus de place sur le disque »

```bash
df -h                                  # quel système de fichiers est plein ?
df -i                                  # ou manque-t-il des inodes ?
sudo du -xh / --max-depth=2 2>/dev/null | sort -rh | head -20
sudo journalctl --vacuum-size=200M
sudo apt clean
sudo lsof +L1                          # fichiers supprimés mais toujours ouverts
```

## 25.4 « Je n'ai pas de réseau »

Procédez de bas en haut :

```bash
ip -br link                 # 1. l'interface est-elle UP ?
ip -br addr                 # 2. a-t-elle une adresse IP ?
ip route                    # 3. y a-t-il une route par défaut ?
ping -c 2 192.168.1.1       # 4. la passerelle répond-elle ?
ping -c 2 8.8.8.8           # 5. Internet répond-il (par IP) ?
ping -c 2 example.org       # 6. le DNS fonctionne-t-il ?
```

Le premier échec indique la couche à examiner.

## 25.5 « Permission denied »

```bash
id                              # qui suis-je, dans quels groupes ?
ls -l fichier                   # droits du fichier
namei -l /chemin/complet/fichier   # droits de CHAQUE répertoire du chemin (le x manquant est fréquent)
getfacl fichier                 # ACL éventuelles
```

Pensez aussi à SELinux/AppArmor, aux options de montage (`noexec`, `ro`) et aux attributs (`lsattr`).

## 25.6 « Le système est lent »

```bash
uptime            # charge élevée ?
top               # quel processus consomme ?
free -h           # swap utilisé ?
iostat -xz 2      # disque saturé ?
journalctl -p err -b
```

## 25.7 Mode secours

Si le système ne démarre plus : éditez l'entrée GRUB (`e`), ajoutez `systemd.unit=rescue.target` à la ligne `linux`, puis démarrez avec `Ctrl + X`. Le système root étant parfois monté en lecture seule, remontez-le avec `mount -o remount,rw /`.

---

[← 24. Démarrage du système](24-demarrage.md) · [Sommaire](README.md) · [26. Aide-mémoire →](26-aide-memoire.md)
