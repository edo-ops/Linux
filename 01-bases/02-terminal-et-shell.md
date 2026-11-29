[← 01. Introduction à Linux](01-introduction.md) · [Sommaire](../README.md) · [03. L'arborescence du système de fichiers →](03-arborescence.md)

---

# 2. Le terminal et le shell

## 2.1 Définitions

- **Terminal** : la fenêtre (ou la console) dans laquelle on tape des commandes.
- **Shell** : le programme qui interprète ces commandes (`bash`, `zsh`, `sh`, `fish`…). Ici : **Bash**.

```bash
echo $SHELL        # shell de connexion de l'utilisateur
echo $0            # shell courant
cat /etc/shells    # shells disponibles
```

## 2.2 Anatomie d'une commande

```text
commande  [options]  [arguments]
```

```bash
ls -l /etc
# ls    = la commande
# -l    = une option (format long)
# /etc  = un argument (le répertoire à lister)
```

- **Option courte** : un tiret et une lettre (`-l`), combinables (`-lah`).
- **Option longue** : deux tirets et un mot (`--all`, `--human-readable`).
- `--` signale la fin des options : `rm -- -fichier-bizarre`.

## 2.3 Le prompt

```text
alice@serveur:~$
```

| Élément | Signification |
|---|---|
| `alice` | utilisateur courant |
| `serveur` | nom de la machine |
| `~` | répertoire courant **abrégé** ; `~` seul désigne le répertoire personnel |
| `$` | utilisateur normal (`#` pour root) |

## 2.4 Obtenir de l'aide

```bash
man ls              # manuel complet (q pour quitter, / pour chercher)
man -k copier       # recherche par mot-clé (équivalent : apropos)
ls --help           # aide courte
help cd             # aide des commandes internes de Bash
info coreutils      # documentation GNU détaillée
type ls             # nature de la commande : alias, interne, binaire ?
which python3       # chemin de l'exécutable
whatis ls           # description en une ligne
```

Les pages de manuel sont organisées en **sections** : 1 (commandes), 5 (formats de fichiers), 8 (administration). Exemple : `man 5 passwd` documente le fichier `/etc/passwd`, `man 1 passwd` la commande.

## 2.5 Raccourcis clavier indispensables

| Raccourci | Action |
|---|---|
| `Tab` | autocomplétion (appuyer deux fois pour lister les choix) |
| `↑` / `↓` | parcourir l'historique |
| `Ctrl + R` | recherche inversée dans l'historique |
| `Ctrl + C` | interrompre la commande en cours |
| `Ctrl + D` | fin de saisie / fermer le shell |
| `Ctrl + Z` | suspendre la commande (voir [§12](../02-administration/12-processus.md)) |
| `Ctrl + L` | effacer l'écran (équivalent de `clear`) |
| `Ctrl + A` / `Ctrl + E` | début / fin de ligne |
| `Ctrl + U` / `Ctrl + K` | effacer vers le début / vers la fin |
| `Ctrl + W` | effacer le mot précédent |
| `Alt + .` | réinsérer le dernier argument de la commande précédente |
| `!!` | *expansion d'historique* : répéter la dernière commande (voir §2.6) |

## 2.6 Historique

```bash
history             # liste numérotée
history | grep ssh  # retrouver une commande
!42                 # relancer la commande n°42
!!                  # répéter la dernière commande
sudo !!             # relancer la dernière commande en root
```

## 2.7 Guillemets et échappement

```bash
nom="Alice"
echo $nom           # Alice
echo "Salut $nom"   # Salut Alice   (les variables sont interprétées)
echo 'Salut $nom'   # Salut $nom    (tout est littéral)
echo Salut\ monde   # le backslash échappe le caractère suivant
```

## 2.8 Jokers (*globbing*)

Le shell développe ces motifs **avant** d'exécuter la commande.

| Motif | Signification |
|---|---|
| `*` | zéro ou plusieurs caractères |
| `?` | exactement un caractère |
| `[abc]` | un caractère parmi a, b ou c |
| `[a-z]` | un caractère dans la plage |
| `{a,b,c}` | développement d'accolades |

```bash
ls *.txt                 # tous les fichiers .txt
ls photo?.jpg            # photo1.jpg, photoA.jpg…
mkdir -p projet/{src,docs,tests}
cp config.conf{,.bak}    # équivaut à cp config.conf config.conf.bak
```

---

[← 01. Introduction à Linux](01-introduction.md) · [Sommaire](../README.md) · [03. L'arborescence du système de fichiers →](03-arborescence.md)
