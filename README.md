# Cours Linux

Un cours progressif pour apprendre à utiliser et administrer un système Linux en ligne de commande, des premiers pas jusqu'à l'automatisation et la sécurité. Chaque chapitre est un fichier indépendant : lisez-les dans l'ordre ou piochez le thème dont vous avez besoin.

> **Public visé** : débutants complets comme utilisateurs souhaitant consolider leurs bases.  
> **Distribution de référence** : Debian / Ubuntu. Les équivalents Red Hat / Fedora / Rocky sont indiqués quand ils diffèrent.  
> **Prérequis** : une machine Linux (physique, virtuelle, conteneur, WSL) et un accès à un terminal.

## Comment utiliser ce cours

- **Débutant** : suivez les parties 1 à 3 dans l'ordre, en tapant chaque commande, puis faites les exercices du niveau correspondant ([chapitre 27](05-reference-pratique/27-exercices.md)).
- **Administrateur** : allez directement à la partie voulue ; chaque chapitre est autonome et renvoie vers les chapitres liés.
- **Dépannage rapide** : consultez l'[aide-mémoire](05-reference-pratique/26-aide-memoire.md) et la [méthode de dépannage](04-exploitation-securite/25-depannage.md).
- **Pratique** : les 26 exercices du chapitre 27 ont leurs pistes et [corrigés](05-reference-pratique/corriges-exercices.md).
- **Projet final** : mettez en œuvre un serveur routeur avec DHCP, DNS, LDAP et FTP dans le [chapitre 29](06-projet-final/29-tp-final.md).
- Testez sur une **machine jetable** : un conteneur suffit pour les premiers chapitres, mais les exercices avancés nécessitent une VM avec accès root. Certaines commandes sont destructrices.

## Partie 1 — Les bases

| N° | Chapitre | Contenu |
|---|---|---|
| 1 | [Introduction à Linux](01-bases/01-introduction.md) | Qu'est-ce que Linux, distributions, philosophie Unix |
| 2 | [Le terminal et le shell](01-bases/02-terminal-et-shell.md) | Commandes, aide, raccourcis, guillemets, jokers |
| 3 | [L'arborescence du système de fichiers](01-bases/03-arborescence.md) | Hiérarchie des répertoires (FHS), chemins, navigation |
| 4 | [Gérer les fichiers et les répertoires](01-bases/04-fichiers-et-repertoires.md) | Créer, copier, déplacer, supprimer, liens |
| 5 | [Lire, chercher et filtrer](01-bases/05-lire-chercher-filtrer.md) | cat, less, head, tail, grep, find, expressions régulières |
| 6 | [Redirections et tubes](01-bases/06-redirections-et-tubes.md) | stdin/stdout/stderr, pipes, tee, xargs, here-documents |
| 7 | [Traitement de texte en ligne de commande](01-bases/07-traitement-de-texte.md) | sort, uniq, cut, tr, sed, awk, diff |
| 8 | [Éditeurs de texte](01-bases/08-editeurs.md) | nano et vim |

## Partie 2 — Administration système

| N° | Chapitre | Contenu |
|---|---|---|
| 9 | [Utilisateurs et groupes](02-administration/09-utilisateurs-et-groupes.md) | Comptes, groupes, sudo, su |
| 10 | [Permissions](02-administration/10-permissions.md) | chmod, chown, umask, setuid/setgid/sticky, ACL |
| 11 | [Gestion des paquets](02-administration/11-paquets.md) | apt, dpkg, dnf, rpm, compilation |
| 12 | [Processus et tâches](02-administration/12-processus.md) | ps, top, signaux, jobs, priorités |
| 13 | [systemd et les services](02-administration/13-systemd.md) | Services, unités, journalctl, création de service |
| 14 | [Variables d'environnement et configuration du shell](02-administration/14-variables-et-shell.md) | Variables, PATH, .bashrc, alias, codes de retour |
| 15 | [Scripts Bash](02-administration/15-scripts-bash.md) | Variables, conditions, boucles, fonctions, trap |
| 16 | [Planification de tâches](02-administration/16-planification.md) | cron, timers systemd, at |

## Partie 3 — Réseau et stockage

| N° | Chapitre | Contenu |
|---|---|---|
| 17 | [Réseau](03-reseau-stockage/17-reseau.md) | ip, ss, DNS, curl, configuration, pare-feu |
| 18 | [SSH](03-reseau-stockage/18-ssh.md) | Clés, config, scp/rsync, durcissement |
| 19 | [Disques, partitions et systèmes de fichiers](03-reseau-stockage/19-disques.md) | Partitions, mount, fstab, LVM, swap |
| 20 | [Archives et compression](03-reseau-stockage/20-archives.md) | tar, gzip, zip |

## Partie 4 — Exploitation et sécurité

| N° | Chapitre | Contenu |
|---|---|---|
| 21 | [Journaux et logs](04-exploitation-securite/21-journaux.md) | journalctl, /var/log, logrotate |
| 22 | [Surveillance et performances](04-exploitation-securite/22-surveillance.md) | CPU, mémoire, disque, charge, informations système |
| 23 | [Sécurité de base](04-exploitation-securite/23-securite.md) | Principes, check-list de durcissement, outils |
| 24 | [Démarrage du système](04-exploitation-securite/24-demarrage.md) | BIOS/UEFI, GRUB, noyau, systemd, arrêt |
| 25 | [Méthode de dépannage](04-exploitation-securite/25-depannage.md) | Méthode et scénarios courants |

## Partie 5 — Référence et pratique

| N° | Chapitre | Contenu |
|---|---|---|
| 26 | [Aide-mémoire](05-reference-pratique/26-aide-memoire.md) | Récapitulatif des commandes |
| 27 | [Exercices](05-reference-pratique/27-exercices.md) | 26 exercices gradués |
| 28 | [Pour aller plus loin](05-reference-pratique/28-aller-plus-loin.md) | Ressources et sujets suivants |

## Partie 6 — Projet final

| N° | Chapitre | Contenu |
|---|---|---|
| 29 | [TP final : serveur routeur et services LAN](06-projet-final/29-tp-final.md) | 2 cartes réseau, routage/NAT, DHCP, DNS, LDAP, FTP, nftables |

Ressources complémentaires du TP : [script de vérification automatique](06-projet-final/verifier-tp.sh) et [corrigés des scénarios de panne](06-projet-final/corriges-pannes.md).

## Licence

Ce cours est distribué sous [licence MIT](LICENSE). Vous pouvez l'utiliser, le modifier et le redistribuer, y compris à des fins commerciales, à condition de conserver le texte de la licence et la mention de copyright. Aucune garantie n'est fournie.
