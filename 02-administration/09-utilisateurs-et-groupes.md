[← 08. Éditeurs de texte](../01-bases/08-editeurs.md) · [Sommaire](../README.md) · [10. Permissions →](10-permissions.md)

---

# 9. Utilisateurs et groupes

## 9.1 Concepts

- Chaque utilisateur a un **UID**, chaque groupe un **GID**.
- **root** (UID 0) a tous les droits. On évite de s'y connecter directement : on utilise `sudo`.
- Les comptes « système » (UID < 1000 en général) font tourner les services ; les comptes humains commencent à 1000.

## 9.2 Fichiers de gestion

| Fichier | Contenu |
|---|---|
| `/etc/passwd` | liste des comptes (nom, UID, GID, commentaire, home, shell) |
| `/etc/shadow` | empreintes des mots de passe (`600 root:root` ou `640 root:shadow` sur Debian) |
| `/etc/group` | liste des groupes et de leurs membres |
| `/etc/sudoers`, `/etc/sudoers.d/` | règles `sudo` |

Format d'une ligne de `/etc/passwd` :

```text
alice:x:1001:1001:Alice Martin:/home/alice:/bin/bash
 │    │  │    │        │            │          └─ shell de connexion
 │    │  │    │        │            └─ répertoire personnel
 │    │  │    │        └─ commentaire (GECOS)
 │    │  │    └─ GID principal
 │    │  └─ UID
 │    └─ mot de passe (x = stocké dans /etc/shadow)
 └─ nom de connexion
```

## 9.3 Commandes

```bash
whoami                       # utilisateur courant
id                           # UID, GID et groupes
id alice                     # idem pour un autre utilisateur
groups                       # groupes de l'utilisateur courant
who                          # utilisateurs connectés
w                            # connectés + activité
last                         # historique des connexions

sudo useradd -m -s /bin/bash alice     # créer un utilisateur avec son home
sudo passwd alice                       # définir son mot de passe
sudo usermod -aG sudo alice             # ajouter au groupe sudo (Debian/Ubuntu)
sudo usermod -aG wheel alice            # idem sous Red Hat / Fedora
sudo usermod -s /usr/sbin/nologin bob   # interdire la connexion interactive
sudo usermod -L alice                   # verrouille le MOT DE PASSE (-U pour déverrouiller)
sudo usermod -e 1 alice                 # expire le compte : coupe aussi les connexions par clé
sudo userdel -r alice                   # ⚠️ supprime le compte, son home ET sa file de courrier

sudo groupadd equipe                    # créer un groupe
sudo usermod -aG equipe alice           # ajouter alice au groupe
sudo gpasswd -d alice equipe            # retirer alice du groupe
sudo groupdel equipe                    # supprimer le groupe
```

> ⚠️ Avec `usermod`, l'option **`-a` est indispensable** : sans elle, `-G` *remplace* tous les groupes secondaires de l'utilisateur. Les changements de groupe ne s'appliquent qu'à la **prochaine connexion** (ou via `newgrp`).
>
> ⚠️ `userdel -r` est irréversible : il supprime le home, y compris des fichiers appartenant à d'autres utilisateurs, et la file de courrier. Sauvegardez si besoin avant de l'employer.

Sur Debian/Ubuntu, `adduser alice` est un assistant plus convivial que `useradd`.

## 9.4 `sudo` et `su`

```bash
sudo commande          # exécuter une commande en tant que root
sudo -u bob commande   # exécuter en tant que bob
sudo -i                # shell root interactif (environnement de root)
sudo -l                # lister mes droits sudo
su - bob               # devenir bob avec son environnement complet
sudo visudo            # éditer /etc/sudoers avec vérification de syntaxe
```

Exemple de règle dans `/etc/sudoers.d/equipe` (toujours via `sudo visudo -f`) :

```text
%equipe ALL=(ALL) ALL
deploy  ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart monapp
```

Une erreur de syntaxe dans `/etc/sudoers` peut vous priver de `sudo` : utilisez toujours `visudo`.

---

[← 08. Éditeurs de texte](../01-bases/08-editeurs.md) · [Sommaire](../README.md) · [10. Permissions →](10-permissions.md)
