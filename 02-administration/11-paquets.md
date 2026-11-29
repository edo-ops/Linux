[← 10. Permissions](10-permissions.md) · [Sommaire](../README.md) · [12. Processus et tâches →](12-processus.md)

---

# 11. Gestion des paquets

Un **paquet** contient un logiciel, ses fichiers et ses dépendances. Les **dépôts** (*repositories*) sont des serveurs qui les distribuent, avec vérification de signature.

## 11.1 Debian / Ubuntu : `apt`

```bash
sudo apt update                      # rafraîchir la liste des paquets disponibles
sudo apt upgrade                     # mettre à jour les paquets installés
sudo apt full-upgrade                # idem, avec ajout/suppression de dépendances si nécessaire
sudo apt install nginx               # installer
sudo apt install nginx=1.22.1-9      # installer une version précise
sudo apt remove nginx                # désinstaller (garde la configuration)
sudo apt purge nginx                 # désinstaller ET supprimer la configuration
sudo apt autoremove                  # supprimer les dépendances devenues inutiles
sudo apt clean                       # vider le cache de paquets téléchargés

apt search serveur web               # chercher
apt show nginx                       # détails d'un paquet
apt list --installed                 # paquets installés
apt list --upgradable                # mises à jour disponibles
apt policy nginx                     # version installée et versions candidates
```

Commandes de bas niveau `dpkg` :

```bash
dpkg -l | grep nginx          # le paquet est-il installé ?
dpkg -L nginx                 # fichiers installés par le paquet
dpkg -S /usr/sbin/nginx       # quel paquet fournit ce fichier ?
sudo dpkg -i paquet.deb       # installer un .deb local
sudo apt -f install           # réparer les dépendances cassées
```

Sources de paquets : `/etc/apt/sources.list` et `/etc/apt/sources.list.d/`. Pour un dépôt tiers, on installe sa **clé de signature** dans `/etc/apt/keyrings/` et on référence cette clé avec `signed-by=`. Évitez `curl … | sudo bash` sans avoir lu le script.

## 11.2 Red Hat / Fedora / Rocky : `dnf`

```bash
sudo dnf check-update
sudo dnf upgrade
sudo dnf install nginx
sudo dnf remove nginx
sudo dnf search serveur
dnf info nginx
dnf provides /usr/sbin/nginx
rpm -qa | grep nginx          # paquets installés (bas niveau)
rpm -ql nginx                 # fichiers du paquet
```

## 11.3 Correspondance rapide

| Action | Debian / Ubuntu | Red Hat / Fedora |
|---|---|---|
| Mettre à jour l'index | `apt update` | `dnf check-update` |
| Mettre à jour les paquets | `apt upgrade` | `dnf upgrade` |
| Installer | `apt install` | `dnf install` |
| Supprimer | `apt remove` | `dnf remove` |
| Chercher | `apt search` | `dnf search` |
| Quel paquet fournit un fichier ? | `dpkg -S` | `dnf provides` |

## 11.4 Compiler depuis les sources (aperçu)

```bash
sudo apt install build-essential
tar xzf logiciel-1.0.tar.gz && cd logiciel-1.0
./configure --prefix=/usr/local
make
sudo make install
```

À réserver aux cas où aucun paquet n'existe : ces installations ne sont pas suivies par le gestionnaire de paquets.

---

[← 10. Permissions](10-permissions.md) · [Sommaire](../README.md) · [12. Processus et tâches →](12-processus.md)
