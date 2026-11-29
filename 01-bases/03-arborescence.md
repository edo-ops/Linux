[← 02. Le terminal et le shell](02-terminal-et-shell.md) · [Sommaire](../README.md) · [04. Gérer les fichiers et les répertoires →](04-fichiers-et-repertoires.md)

---

# 3. L'arborescence du système de fichiers

Linux utilise **une seule arborescence** partant de la racine `/`. Les disques supplémentaires sont **montés** à un endroit de cet arbre (pas de lettres de lecteur comme `C:`).

## 3.1 Les répertoires principaux (FHS)

| Répertoire | Rôle |
|---|---|
| `/` | racine de tout le système |
| `/bin`, `/sbin` | commandes essentielles (souvent des liens vers `/usr/bin`, `/usr/sbin`) |
| `/boot` | noyau, initramfs, chargeur de démarrage |
| `/dev` | fichiers de périphériques (`/dev/sda`, `/dev/null`, `/dev/tty`) |
| `/etc` | **configuration** du système et des services |
| `/home` | répertoires personnels des utilisateurs |
| `/root` | répertoire personnel de l'administrateur |
| `/lib`, `/lib64` | bibliothèques partagées |
| `/media`, `/mnt` | points de montage (supports amovibles, montages manuels) |
| `/opt` | logiciels tiers optionnels |
| `/proc` | pseudo-fichiers : processus et état du noyau |
| `/sys` | pseudo-fichiers : matériel et pilotes |
| `/run` | données d'exécution volatiles (PID, sockets) |
| `/srv` | données servies par le système (web, FTP…) |
| `/tmp` | fichiers temporaires (souvent vidés au redémarrage) |
| `/usr` | programmes, bibliothèques et documentation (partie « statique ») |
| `/var` | données variables : logs, caches, bases de données, files d'attente |

## 3.2 Chemins absolus et relatifs

- **Absolu** : commence par `/`, indépendant de l'endroit où l'on se trouve (`/etc/ssh/sshd_config`).
- **Relatif** : dépend du répertoire courant (`../docs/notes.txt`).

| Symbole | Signification |
|---|---|
| `.` | répertoire courant |
| `..` | répertoire parent |
| `~` | répertoire personnel |
| `-` | répertoire précédent (avec `cd -`) |

## 3.3 Navigation

```bash
pwd                 # où suis-je ?
ls                  # lister le contenu
ls -l               # format détaillé
ls -a               # inclure les fichiers cachés (commençant par .)
ls -lah             # détaillé + cachés + tailles lisibles
ls -lt              # tri par date de modification
ls -R               # récursif
cd /var/log         # aller dans /var/log
cd                  # retour au répertoire personnel
cd ..               # remonter d'un niveau
cd -                # revenir au répertoire précédent
tree -L 2           # arborescence sur 2 niveaux (paquet « tree »)
```

## 3.4 Lire la sortie de `ls -l`

```text
-rw-r--r-- 1 alice dev 4096 nov. 29 10:15 notes.txt
│└┬┘└┬┘└┬┘ │  │     │   │       │          └─ nom
│ │  │  │  │  │     │   │       └─ date de modification
│ │  │  │  │  │     │   └─ taille en octets
│ │  │  │  │  │     └─ groupe propriétaire
│ │  │  │  │  └─ utilisateur propriétaire
│ │  │  │  └─ nombre de liens durs
│ │  │  └─ droits des « autres »
│ │  └─ droits du groupe
│ └─ droits du propriétaire
└─ type : - fichier, d répertoire, l lien symbolique, c/b périphérique
```

---

[← 02. Le terminal et le shell](02-terminal-et-shell.md) · [Sommaire](../README.md) · [04. Gérer les fichiers et les répertoires →](04-fichiers-et-repertoires.md)
