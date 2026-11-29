[← 13. systemd et les services](13-systemd.md) · [Sommaire](../README.md) · [15. Scripts Bash →](15-scripts-bash.md)

---

# 14. Variables d'environnement et configuration du shell

## 14.1 Variables

```bash
nom="Alice"                # variable locale au shell (pas d'espaces autour du =)
echo "$nom"
export EDITOR=vim          # variable d'environnement : transmise aux programmes lancés
env                        # afficher l'environnement
printenv HOME              # afficher une variable
unset nom                  # supprimer une variable
```

Variables courantes : `HOME`, `USER`, `PATH`, `PWD`, `SHELL`, `LANG`, `EDITOR`, `HOSTNAME`.

## 14.2 La variable `PATH`

`PATH` est la liste (séparée par `:`) des répertoires où le shell cherche les commandes.

```bash
echo $PATH
export PATH="$HOME/bin:$PATH"     # ajouter un répertoire en tête
```

Pour exécuter un script du répertoire courant, il faut le préfixer : `./script.sh`.

## 14.3 Fichiers de configuration de Bash

| Fichier | Quand est-il lu ? |
|---|---|
| `~/.bashrc` | shells interactifs non-login (nouveau terminal) ; aussi lu par les shells *login* Debian via `~/.profile` |
| `~/.bash_profile`, `~/.bash_login` ou `~/.profile` | shells de connexion (login, SSH) — Bash s'arrête au **premier** trouvé |
| `~/.bash_logout` | à la déconnexion |
| `/etc/profile`, `/etc/bash.bashrc` (Debian) ou `/etc/bashrc` (Red Hat) | configuration globale |
| `/etc/environment` | variables globales (format `CLE=valeur`, sans expansion shell) |

Après modification : `source ~/.bashrc` (ou `. ~/.bashrc`). Pour une variable utilisée par un service systemd, préférez `EnvironmentFile=` dans l'unité : son contenu n'est **pas** un script shell (pas d'`export`, ni de substitutions).

## 14.4 Alias et fonctions

```bash
# Dans ~/.bashrc
alias ll='ls -lah'
alias gs='git status'
alias maj='sudo apt update && sudo apt upgrade'

mkcd() { mkdir -p "$1" && cd "$1"; }
```

`alias` seul liste les alias ; `unalias ll` en supprime un.

## 14.5 Code de retour

```bash
ls /existe
echo $?                  # 0 = succès, autre valeur = échec
commande1 && commande2   # commande2 seulement si commande1 réussit
commande1 || commande2   # commande2 seulement si commande1 échoue
commande1 ; commande2    # exécution séquentielle, quel que soit le résultat
```

---

[← 13. systemd et les services](13-systemd.md) · [Sommaire](../README.md) · [15. Scripts Bash →](15-scripts-bash.md)
