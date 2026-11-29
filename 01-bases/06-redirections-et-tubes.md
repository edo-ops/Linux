[← 05. Lire, chercher et filtrer](05-lire-chercher-filtrer.md) · [Sommaire](../README.md) · [07. Traitement de texte en ligne de commande →](07-traitement-de-texte.md)

---

# 6. Redirections et tubes

## 6.1 Les trois flux standards

| Flux | Numéro | Par défaut | Rôle |
|---|---|---|---|
| `stdin` | 0 | clavier | entrée |
| `stdout` | 1 | écran | sortie normale |
| `stderr` | 2 | écran | messages d'erreur |

## 6.2 Redirections

```bash
commande > fichier          # sortie vers un fichier (écrase)
commande >> fichier         # sortie ajoutée à la fin
commande < fichier          # fichier en entrée
commande 2> erreurs.txt     # seulement les erreurs
commande > tout.txt 2>&1    # sortie ET erreurs dans le même fichier
commande &> tout.txt        # raccourci Bash du précédent
commande > /dev/null        # jeter la sortie
commande 2> /dev/null       # jeter les erreurs
```

> L'ordre compte : `cmd > f 2>&1` est correct, `cmd 2>&1 > f` ne l'est pas.

## 6.3 Les tubes (*pipes*)

Le tube `|` envoie la sortie d'une commande vers l'entrée de la suivante.

```bash
find . -maxdepth 1 -type f | wc -l             # compter les fichiers du répertoire courant
ps aux | grep nginx                            # filtrer les processus
cat access.log | cut -d' ' -f1 | sort | uniq -c | sort -rn | head
# → top 10 des adresses IP les plus fréquentes
```

## 6.4 `tee`, `xargs` et substitution de commande

```bash
commande | tee sortie.txt              # affiche ET enregistre
commande | tee -a sortie.txt           # idem en ajoutant
echo "ligne" | sudo tee /etc/fichier   # écrire dans un fichier protégé
ls *.txt | xargs wc -l                 # transformer l'entrée en arguments
echo "Nous sommes le $(date +%F)"      # substitution : exécute et insère le résultat
```

## 6.5 Documents ici (*here-document*)

```bash
cat > config.txt <<'EOF'
serveur=exemple.org
port=8080
EOF
```

Avec `'EOF'` entre guillemets, les variables ne sont pas interprétées.

---

[← 05. Lire, chercher et filtrer](05-lire-chercher-filtrer.md) · [Sommaire](../README.md) · [07. Traitement de texte en ligne de commande →](07-traitement-de-texte.md)
