# Cours Linux complet

Un cours progressif pour apprendre à utiliser et administrer un système Linux en ligne de commande, des premiers pas jusqu'à l'automatisation et la sécurité. Chaque chapitre est un fichier indépendant : lisez-les dans l'ordre ou piochez le thème dont vous avez besoin.

> **Public visé** : débutants complets comme utilisateurs souhaitant consolider leurs bases.  
> **Distribution de référence** : Debian / Ubuntu. Les équivalents Red Hat / Fedora / Rocky sont indiqués quand ils diffèrent.  
> **Prérequis** : une machine Linux (physique, virtuelle, conteneur, WSL) et un accès à un terminal.

## Comment utiliser ce cours

- **Débutant** : suivez les parties 1 à 3 dans l'ordre, en tapant chaque commande, puis faites les exercices du niveau correspondant ([chapitre 27](27-exercices.md)).
- **Administrateur** : allez directement à la partie voulue ; chaque chapitre est autonome et renvoie vers les chapitres liés.
- **Dépannage rapide** : consultez l'[aide-mémoire](26-aide-memoire.md) et la [méthode de dépannage](25-depannage.md).
- Testez sur une **machine jetable** (VM ou conteneur) : certaines commandes sont destructrices.

## Partie 1 — Les bases

| N° | Chapitre | Contenu |
|---|---|---|
| 1 | [Introduction à Linux](01-introduction.md) | Qu'est-ce que Linux, distributions, philosophie Unix |
| 2 | [Le terminal et le shell](02-terminal-et-shell.md) | Commandes, aide, raccourcis, guillemets, jokers |
| 3 | [L'arborescence du système de fichiers](03-arborescence.md) | Hiérarchie des répertoires (FHS), chemins, navigation |
| 4 | [Gérer les fichiers et les répertoires](04-fichiers-et-repertoires.md) | Créer, copier, déplacer, supprimer, liens |
| 5 | [Lire, chercher et filtrer](05-lire-chercher-filtrer.md) | cat, less, head, tail, grep, find, expressions régulières |
| 6 | [Redirections et tubes](06-redirections-et-tubes.md) | stdin/stdout/stderr, pipes, tee, xargs, here-documents |
| 7 | [Traitement de texte en ligne de commande](07-traitement-de-texte.md) | sort, uniq, cut, tr, sed, awk, diff |
| 8 | [Éditeurs de texte](08-editeurs.md) | nano et vim |

## Partie 2 — Administration système

| N° | Chapitre | Contenu |
|---|---|---|
| 9 | [Utilisateurs et groupes](09-utilisateurs-et-groupes.md) | Comptes, groupes, sudo, su |
| 10 | [Permissions](10-permissions.md) | chmod, chown, umask, setuid/setgid/sticky, ACL |
| 11 | [Gestion des paquets](11-paquets.md) | apt, dpkg, dnf, rpm, compilation |
| 12 | [Processus et tâches](12-processus.md) | ps, top, signaux, jobs, priorités |
| 13 | [systemd et les services](13-systemd.md) | Services, unités, journalctl, création de service |
| 14 | [Variables d'environnement et configuration du shell](14-variables-et-shell.md) | Variables, PATH, .bashrc, alias, codes de retour |
| 15 | [Scripts Bash](15-scripts-bash.md) | Variables, conditions, boucles, fonctions, trap |
| 16 | [Planification de tâches](16-planification.md) | cron, timers systemd, at |

## Partie 3 — Réseau et stockage

| N° | Chapitre | Contenu |
|---|---|---|
| 17 | [Réseau](17-reseau.md) | ip, ss, DNS, curl, configuration, pare-feu |
| 18 | [SSH](18-ssh.md) | Clés, config, scp/rsync, durcissement |
| 19 | [Disques, partitions et systèmes de fichiers](19-disques.md) | Partitions, mount, fstab, LVM, swap |
| 20 | [Archives et compression](20-archives.md) | tar, gzip, zip |

## Partie 4 — Exploitation et sécurité

| N° | Chapitre | Contenu |
|---|---|---|
| 21 | [Journaux et logs](21-journaux.md) | journalctl, /var/log, logrotate |
| 22 | [Surveillance et performances](22-surveillance.md) | CPU, mémoire, disque, charge, informations système |
| 23 | [Sécurité de base](23-securite.md) | Principes, check-list de durcissement, outils |
| 24 | [Démarrage du système](24-demarrage.md) | BIOS/UEFI, GRUB, noyau, systemd, arrêt |
| 25 | [Méthode de dépannage](25-depannage.md) | Méthode et scénarios courants |

## Partie 5 — Référence et pratique

| N° | Chapitre | Contenu |
|---|---|---|
| 26 | [Aide-mémoire](26-aide-memoire.md) | Récapitulatif des commandes |
| 27 | [Exercices](27-exercices.md) | 26 exercices gradués |
| 28 | [Pour aller plus loin](28-aller-plus-loin.md) | Ressources et sujets suivants |

## Licence

Ce cours est libre d'utilisation. Adaptez-le, partagez-le et améliorez-le : les corrections et contributions sont les bienvenues.
