[← 09. Utilisateurs et groupes](09-utilisateurs-et-groupes.md) · [Sommaire](../README.md) · [11. Gestion des paquets →](11-paquets.md)

---

# 10. Permissions

## 10.1 Le modèle

Chaque fichier a un **propriétaire**, un **groupe** et trois jeux de droits : **u**ser, **g**roup, **o**thers.

| Droit | Sur un fichier | Sur un répertoire |
|---|---|---|
| `r` (4) | lire | lister le contenu |
| `w` (2) | modifier | créer, renommer, supprimer des entrées |
| `x` (1) | exécuter | traverser (`cd`, accéder aux entrées) |

## 10.2 Notation octale

Chaque jeu de droits est la **somme** des valeurs (r=4, w=2, x=1).

| Octal | Symbolique | Usage typique |
|---|---|---|
| `755` | `rwxr-xr-x` | répertoires, programmes |
| `644` | `rw-r--r--` | fichiers ordinaires |
| `600` | `rw-------` | fichiers privés (clés SSH) |
| `700` | `rwx------` | répertoires privés (`~/.ssh`) |
| `664` | `rw-rw-r--` | fichiers partagés dans un groupe |
| `777` | `rwxrwxrwx` | **à éviter** : tout le monde peut tout faire |

## 10.3 Commandes

```bash
chmod 644 fichier.txt           # notation octale
chmod u+x script.sh             # ajouter l'exécution au propriétaire
chmod g-w fichier.txt           # retirer l'écriture au groupe
chmod o= fichier.txt            # retirer tous les droits aux autres
chmod a+r fichier.txt           # lecture pour tous
chmod -R 755 dossier/           # ⚠️ rend AUSSI tous les fichiers exécutables
chmod -R u=rwX,g=rX,o= dossier/ # X = exécution pour les répertoires et fichiers déjà exécutables

sudo chown alice fichier.txt            # changer le propriétaire
sudo chown alice:equipe fichier.txt     # propriétaire et groupe
sudo chown -R alice: dossier/           # récursif, groupe = groupe principal d'alice
sudo chgrp equipe fichier.txt           # changer le groupe seul
```

## 10.4 `umask`

Le `umask` retire des droits aux fichiers nouvellement créés.

```bash
umask          # 0022 : fichiers en 644, répertoires en 755
umask 077      # fichiers en 600, répertoires en 700 (usage strict)
```

## 10.5 Droits spéciaux

| Droit | Octal | Effet |
|---|---|---|
| **setuid** | 4000 | un programme s'exécute avec les droits de son **propriétaire** (ex. `passwd`) |
| **setgid** | 2000 | sur un programme : droits du groupe ; sur un répertoire : les nouveaux fichiers héritent du groupe du répertoire |
| **sticky bit** | 1000 | sur un répertoire : seul le propriétaire du fichier (ou du répertoire) peut le supprimer (ex. `/tmp`) |

```bash
chmod 2775 /srv/projet     # répertoire partagé avec setgid
chmod +t /srv/depot        # sticky bit
ls -ld /tmp                # drwxrwxrwt : le « t » final est le sticky bit
```

Note : Linux **ignore le bit setuid sur les scripts interprétés** (bash, Python) : il ne s'applique qu'aux binaires. Un binaire setuid root mal écrit est une faille de sécurité classique — à réserver aux cas vraiment nécessaires.

## 10.6 ACL (permissions fines)

Quand le modèle propriétaire/groupe/autres ne suffit pas :

```bash
sudo apt install acl
setfacl -m u:bob:rw fichier.txt     # donner rw à bob
setfacl -m g:equipe:rx dossier/     # donner rx au groupe equipe
setfacl -d -m g::rwx dossier/       # ACL par défaut : héritage pour les nouveaux fichiers
getfacl fichier.txt                 # afficher les ACL
setfacl -x u:bob fichier.txt        # retirer l'entrée de bob
ls -l fichier.txt                   # un « + » final signale une ACL
```

`getfacl` affiche une ligne `mask::` : le **masque** plafonne les droits effectifs des utilisateurs et groupes nommés. Une entrée qui paraît large peut donc être réduite par le masque.

---

[← 09. Utilisateurs et groupes](09-utilisateurs-et-groupes.md) · [Sommaire](../README.md) · [11. Gestion des paquets →](11-paquets.md)
