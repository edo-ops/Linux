[← 14. Variables d'environnement et configuration du shell](14-variables-et-shell.md) · [Sommaire](../README.md) · [16. Planification de tâches →](16-planification.md)

---

# 15. Scripts Bash

## 15.1 Premier script

```bash
#!/usr/bin/env bash
# sauvegarde.sh : sauvegarde un répertoire dans une archive datée
set -euo pipefail

SOURCE="${1:?Usage: $0 <répertoire>}"
DEST="${DEST:-$HOME/backups}"     # surchargeable : DEST=/var/backups avec sudo
mkdir -p "$DEST"
DATE="$(date +%F_%H%M)"

tar czf "${DEST}/backup_${DATE}.tar.gz" "$SOURCE"
echo "Sauvegarde terminée : ${DEST}/backup_${DATE}.tar.gz"
```

```bash
chmod +x sauvegarde.sh
./sauvegarde.sh /etc
```

- `#!/usr/bin/env bash` (*shebang*) indique l'interpréteur.
- `set -e` : arrêt à la première erreur. `set -u` : erreur si variable non définie. `set -o pipefail` : un tube échoue si l'une de ses commandes échoue.
- **Toujours mettre les variables entre guillemets** : `"$var"`.
- Ici `DEST` pointe vers `$HOME/backups` pour pouvoir être lancé sans root. Pour écrire dans `/var/backups` (répertoire `root:root`), utilisez `sudo DEST=/var/backups ./sauvegarde.sh /etc`.

## 15.2 Variables spéciales

| Variable | Signification |
|---|---|
| `$0` | nom du script |
| `$1`, `$2`… | arguments positionnels |
| `$#` | nombre d'arguments |
| `$@` | tous les arguments (à utiliser entre guillemets : `"$@"`) |
| `$?` | code de retour de la dernière commande |
| `$$` | PID du script |

## 15.3 Conditions

```bash
if [[ -f "$fichier" ]]; then
    echo "Le fichier existe"
elif [[ -d "$fichier" ]]; then
    echo "C'est un répertoire"
else
    echo "Introuvable"
fi
```

| Test fichier | Vrai si… | Test nombre | Test chaîne |
|---|---|---|---|
| `-e f` | existe | `-eq` égal | `==` égal |
| `-f f` | fichier ordinaire | `-ne` différent | `!=` différent |
| `-d f` | répertoire | `-lt` / `-le` inférieur (ou égal) | `-z s` vide |
| `-r f` / `-w f` / `-x f` | lisible / modifiable / exécutable | `-gt` / `-ge` supérieur (ou égal) | `-n s` non vide |
| `-s f` | non vide | | |

```bash
if [[ $# -lt 1 ]]; then echo "Argument manquant" >&2; exit 1; fi
if [[ $EUID -ne 0 ]]; then echo "À lancer en root" >&2; exit 1; fi
```

## 15.4 Boucles

```bash
for fichier in *.txt; do
    echo "Traitement de $fichier"
done

for i in {1..5}; do echo "$i"; done

while read -r ligne; do
    echo "Ligne : $ligne"
done < fichier.txt

compteur=0
while [[ $compteur -lt 3 ]]; do
    echo "$compteur"
    ((++compteur))
done
```

## 15.5 `case`

```bash
case "$1" in
    start)   echo "Démarrage" ;;
    stop)    echo "Arrêt" ;;
    restart) echo "Redémarrage" ;;
    *)       echo "Usage: $0 {start|stop|restart}" >&2; exit 1 ;;
esac
```

## 15.6 Fonctions

```bash
log() {
    local niveau="$1"; shift
    echo "[$(date '+%F %T')] [$niveau] $*"
}

log INFO "Démarrage du script"
log ERROR "Quelque chose a échoué"
```

## 15.7 Tableaux

```bash
fruits=("pomme" "poire" "cerise")
echo "${fruits[0]}"            # pomme
echo "${fruits[@]}"            # tous les éléments
echo "${#fruits[@]}"           # nombre d'éléments
for f in "${fruits[@]}"; do echo "$f"; done
```

## 15.8 Nettoyage avec `trap`

```bash
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT       # exécuté à la sortie du script, quoi qu'il arrive
```

## 15.9 Bonnes pratiques

- Vérifier les scripts avec **ShellCheck** (`shellcheck script.sh`).
- Utiliser `mktemp` plutôt que des noms de fichiers temporaires prévisibles.
- Ne jamais écrire de mots de passe en dur dans un script versionné.
- Envoyer les messages d'erreur sur `stderr` (`>&2`) et sortir avec un code non nul.
- Tester en mode simulation (« dry run ») avant les opérations destructrices.

---

[← 14. Variables d'environnement et configuration du shell](14-variables-et-shell.md) · [Sommaire](../README.md) · [16. Planification de tâches →](16-planification.md)
