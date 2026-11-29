[← 03. L'arborescence du système de fichiers](03-arborescence.md) · [Sommaire](../README.md) · [05. Lire, chercher et filtrer →](05-lire-chercher-filtrer.md)

---

# 4. Gérer les fichiers et les répertoires

## 4.1 Créer

```bash
touch fichier.txt            # crée un fichier vide (ou met à jour sa date)
mkdir dossier                # crée un répertoire
mkdir -p a/b/c               # crée toute la hiérarchie
```

## 4.2 Copier, déplacer, renommer

```bash
cp source.txt copie.txt          # copier un fichier
cp -r dossier/ sauvegarde/       # copier un répertoire (récursif)
cp -a dossier/ sauvegarde/       # copie fidèle : droits, dates, liens
cp -i a.txt b.txt                # demande confirmation avant d'écraser
mv ancien.txt nouveau.txt        # renommer
mv fichier.txt /tmp/             # déplacer
mv -n a b                        # ne pas écraser
```

## 4.3 Supprimer

```bash
rm fichier.txt           # supprimer un fichier
rm -i fichier.txt        # avec confirmation
rm -r dossier/           # supprimer un répertoire et son contenu
rmdir dossier_vide       # supprimer un répertoire vide
```

> ⚠️ **Il n'y a pas de corbeille en ligne de commande.** `rm` est définitif.
> Ne tapez jamais `rm -rf` sans avoir relu **deux fois** le chemin, en particulier avec une variable ou un joker (`rm -rf $DIR/*` avec `$DIR` vide devient `rm -rf /*`). Avant une suppression par motif, testez avec `ls` pour voir ce qui sera concerné.

## 4.4 Liens

```bash
ln -s /chemin/cible lien          # lien symbolique (un raccourci)
ln fichier lien_dur               # lien dur (un second nom pour les mêmes données)
readlink -f lien                  # résoudre le chemin réel
```

| | Lien symbolique | Lien dur |
|---|---|---|
| Pointe vers | un **chemin** | des **données** (inode) |
| Traverse les systèmes de fichiers | oui | non |
| Fonctionne sur un répertoire | oui | non |
| Si la cible est supprimée | lien cassé | données conservées |

## 4.5 Informations sur les fichiers

```bash
file image.png        # type réel du contenu
stat fichier.txt      # inode, taille, droits, dates
du -sh dossier/       # taille d'un répertoire
du -h --max-depth=1 . # taille de chaque sous-répertoire
df -h                 # espace disque par système de fichiers
```

---

[← 03. L'arborescence du système de fichiers](03-arborescence.md) · [Sommaire](../README.md) · [05. Lire, chercher et filtrer →](05-lire-chercher-filtrer.md)
