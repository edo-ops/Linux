[← 19. Disques, partitions et systèmes de fichiers](19-disques.md) · [Sommaire](../README.md) · [21. Journaux et logs →](../04-exploitation-securite/21-journaux.md)

---

# 20. Archives et compression

```bash
# tar : archive (c créer, x extraire, t lister, f fichier, v verbeux, z gzip, j bzip2, J xz)
tar cvf archive.tar dossier/            # créer une archive
tar czvf archive.tar.gz dossier/        # créer + compresser en gzip
tar cJvf archive.tar.xz dossier/        # xz : meilleure compression, plus lent
tar tzvf archive.tar.gz                 # lister le contenu
tar xzvf archive.tar.gz                 # extraire
tar xzvf archive.tar.gz -C /tmp/        # extraire dans un répertoire donné
tar xzvf archive.tar.gz chemin/fichier  # extraire un seul élément

gzip fichier         # compresse (remplace le fichier par fichier.gz)
gunzip fichier.gz    # décompresse
zip -r archive.zip dossier/
unzip archive.zip -d destination/
zcat fichier.gz | head          # lire sans décompresser sur disque
```

Mnémotechnique : « **c**réer = `czf` », « e**x**traire = `xzf` », « lis**t**er = `tzf` ».

---

[← 19. Disques, partitions et systèmes de fichiers](19-disques.md) · [Sommaire](../README.md) · [21. Journaux et logs →](../04-exploitation-securite/21-journaux.md)
