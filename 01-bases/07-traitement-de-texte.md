[← 06. Redirections et tubes](06-redirections-et-tubes.md) · [Sommaire](../README.md) · [08. Éditeurs de texte →](08-editeurs.md)

---

# 7. Traitement de texte en ligne de commande

```bash
sort fichier.txt                 # tri alphabétique
sort -n nombres.txt              # tri numérique
sort -r fichier.txt              # tri inverse
sort -u fichier.txt              # tri et suppression des doublons
uniq fichier.txt                 # supprime les doublons CONSÉCUTIFS (trier avant !)
uniq -c fichier.txt              # compte les occurrences
cut -d: -f1,3 /etc/passwd        # champs 1 et 3, séparateur « : »
cut -c1-10 fichier.txt           # caractères 1 à 10
tr 'a-z' 'A-Z' < fichier.txt     # minuscules → majuscules
tr -d '\r' < dos.txt > unix.txt  # supprimer les retours chariot Windows
paste a.txt b.txt                # fusionner ligne à ligne
diff ancien.txt nouveau.txt      # différences (-u pour le format unifié)
column -t -s: /etc/passwd        # aligner en colonnes
```

## 7.1 `sed` : éditeur de flux

```bash
sed 's/ancien/nouveau/' f.txt           # remplace la 1re occurrence de chaque ligne
sed 's/ancien/nouveau/g' f.txt          # remplace toutes les occurrences
sed -i 's/ancien/nouveau/g' f.txt       # modifie le fichier en place
sed -i.bak 's/a/b/g' f.txt              # idem avec sauvegarde .bak
sed -n '5,10p' f.txt                    # affiche les lignes 5 à 10
sed '/^#/d' f.txt                       # supprime les lignes de commentaires
sed '3d' f.txt                          # supprime la ligne 3
```

## 7.2 `awk` : traitement par colonnes

```bash
awk '{print $1}' f.txt                       # 1re colonne (séparateur : espaces)
awk -F: '{print $1, $3}' /etc/passwd         # séparateur « : »
awk -F: '$3 > 1000' /etc/passwd              # filtre sur une condition (UID > 1000)
awk -F: '$3 >= 1000 {print $1}' /etc/passwd  # utilisateurs « humains »
awk '{somme += $2} END {print somme}' f.txt  # total d'une colonne
awk 'END {print NR}' f.txt                   # nombre de lignes
```

---

[← 06. Redirections et tubes](06-redirections-et-tubes.md) · [Sommaire](../README.md) · [08. Éditeurs de texte →](08-editeurs.md)
