[← 25. Méthode de dépannage](../04-exploitation-securite/25-depannage.md) · [Sommaire](../README.md) · [27. Exercices →](27-exercices.md) · [Corrigés](corriges-exercices.md)

---

# 26. Aide-mémoire

## Navigation et fichiers

| Besoin | Commande |
|---|---|
| Où suis-je ? | `pwd` |
| Lister | `ls -lah` |
| Aller à | `cd chemin` |
| Créer répertoire | `mkdir -p a/b` |
| Copier | `cp -a src dst` |
| Déplacer / renommer | `mv src dst` |
| Supprimer | `rm -r cible` |
| Voir un fichier | `less f` / `cat f` |
| Fin d'un fichier en direct | `tail -f f` |
| Chercher un fichier | `find . -name "*.log"` |
| Chercher du texte | `grep -rn "motif" .` |
| Taille | `du -sh *` · `df -h` |

## Système

| Besoin | Commande |
|---|---|
| Version de l'OS | `cat /etc/os-release` |
| Qui suis-je ? | `id` |
| Processus | `ps aux` · `top` · `htop` |
| Arrêter un processus | `kill PID` |
| État d'un service | `systemctl status svc` |
| Logs d'un service | `journalctl -u svc -f` |
| Installer un paquet | `sudo apt install pkg` |
| Mémoire | `free -h` |
| Ports en écoute | `ss -tulpn` |
| Adresse IP | `ip -br a` |

## Permissions

| Besoin | Commande |
|---|---|
| Fichier normal | `chmod 644 fichier` |
| Script / répertoire | `chmod 755 script` / `chmod 755 dossier` |
| Privé | `chmod 600 fichier` / `chmod 700 dossier` |
| Héritage du groupe | `chmod 2770 dossier` (bit setgid) |
| ACL par défaut | `setfacl -d -m g::rwx dossier` |
| Changer propriétaire | `chown user:groupe f` |
| Ajouter à un groupe | `usermod -aG groupe user` |

## Redirections

| Syntaxe | Effet |
|---|---|
| `>` / `>>` | écraser / ajouter |
| `2>` | erreurs seulement |
| `&>` | sortie + erreurs |
| `\|` | tube |
| `&&` / `\|\|` | si succès / si échec |

## Texte et filtres

| Besoin | Commande |
|---|---|
| Trier sans doublons | `sort -u f` |
| Compter les occurrences | `sort f \| uniq -c \| sort -rn` |
| Extraire des champs | `cut -d: -f1,3 /etc/passwd` |
| Remplacer | `sed 's/a/b/g' f` · `sed -i.bak 's/a/b/g' f` |
| Colonnes et conditions | `awk -F: '$3 >= 1000 {print $1}' /etc/passwd` |
| Regex étendue | `grep -E "erreur\|warning" f` |
| Lignes vides / commentaires | `grep -vE '^[[:space:]]*(#\|$)' f` |

## Shell et scripts

| Besoin | Commande |
|---|---|
| Code de retour | `echo $?` |
| Alias | `alias ll='ls -lah'` |
| Historique | `history \| tail` |
| Boucle | `for f in *.txt; do echo "$f"; done` |
| Script robuste | `set -euo pipefail` |
| Vérification | `shellcheck script.sh` |

## Planification et services

| Besoin | Commande |
|---|---|
| Table cron utilisateur | `crontab -e` (chemins absolus) |
| Toutes les 10 minutes | `*/10 * * * * /usr/local/bin/script.sh` |
| Timer systemd | `OnCalendar=*:0/10` puis `systemctl enable --now x.timer` |
| État d'un service | `systemctl status svc` |
| Logs d'un service | `journalctl -u svc -f` |
| Exécution unique | `echo "cmd" \| at 23:00` |

## Archives et transfert

| Besoin | Commande |
|---|---|
| Créer une archive | `tar czf archive.tar.gz dossier/` |
| Lister / extraire | `tar tzf archive.tar.gz` · `tar xzf archive.tar.gz -C dest/` |
| gzip | `gzip f` · `gunzip f.gz` |
| Copie distante | `scp f user@hote:/tmp/` · `rsync -avz src/ user@hote:/dest/` |

## Réseau, stockage et dépannage

| Besoin | Commande |
|---|---|
| Adresses / routes | `ip -br a` · `ip route` |
| Ports (PID avec sudo) | `sudo ss -tulpn` |
| HTTP / DNS | `curl -fsSL URL` · `dig domaine` · `getent hosts domaine` |
| Test de port | `nc -zv hote 22` |
| Disques / montages | `lsblk` · `findmnt -T chemin` |
| Vérifier `fstab` | `findmnt --verify` · `sudo mount -a` |
| Espace / inodes | `df -h` · `df -i` · `du -sh dossier` |
| Journaux | `journalctl -b -p err` · `dmesg -T` |
| Droits bloquants | `namei -l chemin` |
| Fichiers supprimés ouverts | `lsof +L1` |

---

[← 25. Méthode de dépannage](../04-exploitation-securite/25-depannage.md) · [Sommaire](../README.md) · [27. Exercices →](27-exercices.md) · [Corrigés](corriges-exercices.md)
