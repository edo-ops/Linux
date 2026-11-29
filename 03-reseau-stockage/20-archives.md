[← 19. Disques, partitions et systèmes de fichiers](19-disques.md) · [Sommaire](../README.md) · [21. Journaux et logs →](../04-exploitation-securite/21-journaux.md)

---

# 20. Archives et compression

Une **archive** regroupe plusieurs fichiers en un seul ; la **compression** réduit sa taille. `tar` fait les deux avec les options `z` (gzip), `j` (bzip2) ou `J` (xz).

## 20.1 `tar` : créer, lister, extraire

```bash
# c = créer, x = extraire, t = lister, f = fichier, v = verbeux
tar cvf archive.tar dossier/              # archive simple
tar czvf archive.tar.gz dossier/          # archive compressée en gzip (courant)
tar cjvf archive.tar.bz2 dossier/         # bzip2 : plus lent, meilleure compression
tar cJvf archive.tar.xz dossier/          # xz : meilleure compression encore
tar tzf archive.tar.gz                    # lister sans extraire
tar xzf archive.tar.gz -C /tmp/           # extraire dans /tmp/
tar xzf archive.tar.gz chemin/fichier     # extraire un seul élément
tar czvf Archive.tgz --exclude='*.tmp' dossier/   # exclure un motif
```

Mnémotechnique : **c**réer = `czf`, e**x**traire = `xzf`, lis**t**er = `tzf`. Le `v` (verbeux) est facultatif.

> ⚠️ Listez toujours une archive avant de l'extraire (`tar tzf ...`) : une archive malveillante peut contenir des chemins absolus ou `../`. Extrayez dans un répertoire dédié avec `-C` plutôt qu'à la racine.

## 20.2 gzip et xz seuls

```bash
gzip fichier            # remplace fichier par fichier.gz
gzip -k fichier         # garde l'original (-k = keep)
gunzip fichier.gz       # décompresse
zcat fichier.gz | head  # lire sans rien écrire sur le disque

xz -k fichier           # idem avec xz (fichier.xz)
xzcat fichier.xz | head
```

`gzip` ne sait archiver qu'**un seul fichier** : pour plusieurs fichiers, utilisez `tar czf`.

## 20.3 zip (interopérable avec Windows)

```bash
zip -r archive.zip dossier/
unzip -l archive.zip              # lister
unzip archive.zip -d destination/
```

## 20.4 Vérifier une archive

```bash
sha256sum archive.tar.gz > archive.sha256
sha256sum -c archive.sha256       # OK / FAILED pour chaque fichier
```

La somme de contrôle ne garantit pas que l'archive est saine : elle vérifie seulement qu'elle n'a pas été modifiée depuis sa création. Testez aussi une restauration réelle de temps en temps (voir §23.2).

---

[← 19. Disques, partitions et systèmes de fichiers](19-disques.md) · [Sommaire](../README.md) · [21. Journaux et logs →](../04-exploitation-securite/21-journaux.md)
