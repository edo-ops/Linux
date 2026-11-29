[Sommaire](../README.md) · [02. Le terminal et le shell →](02-terminal-et-shell.md)

---

# 1. Introduction à Linux

## 1.1 Qu'est-ce que Linux ?

**Linux** est à strictement parler un **noyau** (*kernel*) : le composant qui dialogue avec le matériel (processeur, mémoire, disques, réseau) et fournit des services aux programmes. Ce qu'on appelle couramment « Linux » est en réalité un **système GNU/Linux** : le noyau, plus des outils système (GNU coreutils, shell, bibliothèques), plus des logiciels.

Une **distribution** assemble tout cela : noyau, outils, gestionnaire de paquets, configuration par défaut.

| Famille | Exemples | Gestionnaire de paquets |
|---|---|---|
| Debian | Debian, Ubuntu, Linux Mint, Raspberry Pi OS | `apt` / `dpkg` |
| Red Hat | RHEL, Fedora, Rocky Linux, AlmaLinux | `dnf` / `rpm` |
| Arch | Arch Linux, Manjaro | `pacman` |
| SUSE | openSUSE, SLES | `zypper` |
| Alpine | Alpine Linux (très répandu en conteneurs) | `apk` |

## 1.2 Philosophie Unix

- **Tout est fichier** : disques, périphériques, processus et sockets sont exposés sous forme de fichiers ou de pseudo-fichiers.
- **Un outil, une tâche** : chaque programme fait une chose et la fait bien.
- **Composition** : on combine de petits outils avec des tubes (`|`) pour résoudre des problèmes complexes.
- **Texte comme interface universelle** : la configuration et les données sont majoritairement en texte brut.
- **Multi-utilisateur** : le système sépare strictement les droits de chaque utilisateur.

## 1.3 Pourquoi apprendre la ligne de commande ?

- Les serveurs n'ont généralement **pas d'interface graphique**.
- Elle est **scriptable** donc automatisable et reproductible.
- Elle est **rapide** et utilisable à distance via SSH.
- Elle est **la base** du DevOps, du cloud et des conteneurs.

---

[Sommaire](../README.md) · [02. Le terminal et le shell →](02-terminal-et-shell.md)
