[← 25. Méthode de dépannage](../04-exploitation-securite/25-depannage.md) · [Sommaire](../README.md) · [27. Exercices →](27-exercices.md)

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
| Fichier normal | `chmod 644` |
| Script / répertoire | `chmod 755` |
| Privé | `chmod 600` / `700` |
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

---

[← 25. Méthode de dépannage](../04-exploitation-securite/25-depannage.md) · [Sommaire](../README.md) · [27. Exercices →](27-exercices.md)
