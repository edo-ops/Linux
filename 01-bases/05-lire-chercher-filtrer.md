[← 04. Gérer les fichiers et les répertoires](04-fichiers-et-repertoires.md) · [Sommaire](../README.md) · [06. Redirections et tubes →](06-redirections-et-tubes.md)

---

# 5. Lire, chercher et filtrer

## 5.1 Afficher le contenu

```bash
cat fichier.txt          # afficher en entier
cat -n fichier.txt       # avec numéros de ligne
less fichier.txt         # lecture paginée (q, /motif, n, G, g)
head -n 20 fichier.txt   # 20 premières lignes
tail -n 20 fichier.txt   # 20 dernières lignes
tail -f /var/log/syslog  # suivre en temps réel (Debian ; /var/log/messages sous Red Hat)
wc -l fichier.txt        # nombre de lignes (-w mots, -c octets)
```

## 5.2 Chercher dans le contenu avec `grep`

```bash
grep "erreur" fichier.log         # lignes contenant « erreur »
grep -i "erreur" fichier.log      # insensible à la casse
grep -n "erreur" fichier.log      # avec numéro de ligne
grep -v "debug" fichier.log       # lignes NE contenant PAS « debug »
grep -c "erreur" fichier.log      # nombre de lignes correspondantes
grep -r "TODO" ./projet           # récursif dans un répertoire
grep -rl "TODO" ./projet          # uniquement les noms de fichiers
grep -E "erreur|warning" f.log    # expression régulière étendue
grep -w "root" /etc/passwd        # mot entier
grep -A 2 -B 2 "panic" f.log      # 2 lignes de contexte après et avant
```

## 5.3 Rappels sur les expressions régulières

| Motif | Signification |
|---|---|
| `.` | n'importe quel caractère |
| `^` / `$` | début / fin de ligne |
| `*` | zéro ou plusieurs fois le précédent |
| `+` / `?` | une ou plusieurs / zéro ou une fois (avec `-E`) |
| `[0-9]` | un chiffre |
| `(a\|b)` | a ou b (avec `-E`) |
| `\` | échappe un caractère spécial |

```bash
grep -E "^[0-9]{3}-[0-9]{4}$" numeros.txt
grep -vE '^[[:space:]]*(#|$)' /etc/ssh/sshd_config  # ignore commentaires et lignes vides, même avec des espaces
```

## 5.4 Chercher des fichiers avec `find`

```bash
find /etc -name "*.conf"                  # par nom
find . -iname "*.JPG"                     # insensible à la casse
find /var -type d -name "log*"            # seulement les répertoires
find . -type f -size +100M                # fichiers de plus de 100 Mo
find . -type f -mtime -7                  # modifiés il y a moins de 7 jours
find . -type f -mtime +30                 # modifiés il y a plus de 30 jours
find . -user alice                        # appartenant à alice
find . -perm -4000                        # fichiers avec le bit setuid
find . -name "*.tmp" -delete              # supprimer les résultats
find . -name "*.log" -exec gzip {} \;     # exécuter une commande sur chaque résultat
find . -name "*.txt" -print0 | xargs -0 grep "mot"   # robuste aux espaces dans les noms
```

> ⚠️ `-delete` agit **sans confirmation** et de façon irréversible. Remplacez-le d'abord par `-print` pour vérifier la liste, puis relancez avec `-delete`. De même, `-exec gzip {} \;` remplace chaque fichier par une version compressée : testez sur une copie avant de l'appliquer à des données importantes.

Alternatives rapides : `locate nom` (base indexée, `sudo updatedb` pour la rafraîchir) et `which` / `whereis` pour les commandes.

---

[← 04. Gérer les fichiers et les répertoires](04-fichiers-et-repertoires.md) · [Sommaire](../README.md) · [06. Redirections et tubes →](06-redirections-et-tubes.md)
