[← 11. Gestion des paquets](11-paquets.md) · [Sommaire](../README.md) · [13. systemd et les services →](13-systemd.md)

---

# 12. Processus et tâches

Un **processus** est un programme en cours d'exécution. Chacun possède un **PID** (identifiant) et un **PPID** (PID de son parent). Le premier processus (PID 1) est `systemd` sur la plupart des distributions modernes.

## 12.1 Observer

```bash
ps                     # processus du terminal courant
ps aux                 # tous les processus (format BSD)
ps -ef                 # tous les processus (format System V, avec PPID)
ps aux --sort=-%mem | head    # les plus gourmands en mémoire
pstree -p              # arborescence des processus
pgrep nginx            # PID des processus nommés « nginx »
top                    # vue temps réel (q pour quitter)
htop                   # version plus confortable (paquet « htop »)
```

Dans `top` : `P` trie par CPU, `M` par mémoire, `k` envoie un signal, `1` affiche chaque cœur.

États d'un processus (colonne `STAT`) : `R` en cours, `S` en attente, `D` attente d'E/S (non interruptible), `T` suspendu, `Z` **zombie** (terminé, en attente d'être récupéré par son parent).

## 12.2 Signaux

```bash
kill PID               # envoie SIGTERM (15) : demande l'arrêt propre
kill -9 PID            # SIGKILL : arrêt brutal, non interceptable
kill -HUP PID          # SIGHUP : souvent « recharger la configuration »
killall nginx          # par nom
pkill -x nginx         # par nom exact (plus sûr que -f)
kill -l                # liste des signaux
```

| Signal | N° | Effet |
|---|---|---|
| `SIGHUP` | 1 | rechargement / fin de session |
| `SIGINT` | 2 | interruption (`Ctrl + C`) |
| `SIGKILL` | 9 | arrêt forcé, sans nettoyage |
| `SIGTERM` | 15 | arrêt poli (par défaut) |
| `SIGSTOP` / `SIGCONT` | 19 / 18 | suspendre / reprendre |

> **Bonne pratique** : essayez toujours `SIGTERM` d'abord ; `SIGKILL` seulement si le processus ne réagit pas (il ne pourra pas fermer proprement ses fichiers). `pkill -f` correspond à toute la ligne de commande : `pkill -f "mon script"` peut tuer un éditeur ou un shell contenant cette chaîne. Vérifiez d'abord avec `pgrep -af motif`, puis préférez `pkill -x nom`.

## 12.3 Premier plan et arrière-plan

```bash
commande &             # lancer en arrière-plan
jobs                   # lister les tâches du shell
fg %1                  # ramener la tâche 1 au premier plan
bg %1                  # relancer la tâche 1 suspendue en arrière-plan
# Ctrl + Z : suspend la commande au premier plan

nohup commande > sortie.log 2>&1 &   # survit à la fermeture du terminal
disown %1                            # détacher une tâche du shell
```

Pour des sessions persistantes, utilisez `tmux` ou `screen` : on peut s'y déconnecter et s'y reconnecter plus tard.

## 12.4 Priorités

```bash
nice -n 10 commande        # lancer avec une priorité plus basse (-20 à 19)
renice 5 -p PID            # modifier la priorité d'un processus existant
```

Plus la valeur *nice* est élevée, plus le processus est « gentil » (moins prioritaire).

## 12.5 Fichiers ouverts et ports

```bash
lsof -p PID                # fichiers ouverts par un processus
lsof -i :80                # qui utilise le port 80 ?
lsof +L1                   # fichiers supprimés mais encore ouverts (espace non libéré)
```

---

[← 11. Gestion des paquets](11-paquets.md) · [Sommaire](../README.md) · [13. systemd et les services →](13-systemd.md)
