[← 07. Traitement de texte en ligne de commande](07-traitement-de-texte.md) · [Sommaire](../README.md) · [09. Utilisateurs et groupes →](../02-administration/09-utilisateurs-et-groupes.md)

---

# 8. Éditeurs de texte

## 8.1 `nano` : simple

```bash
nano fichier.txt
```

| Raccourci | Action |
|---|---|
| `Ctrl + O` | enregistrer |
| `Ctrl + X` | quitter |
| `Ctrl + W` | rechercher |
| `Ctrl + K` / `Ctrl + U` | couper / coller une ligne |
| `Ctrl + G` | aide |

## 8.2 `vim` : puissant et omniprésent

`vi` est présent sur la plupart des distributions, mais pas dans toutes les images conteneur minimales (`sudo apt install vim` si besoin ; `vi` y est parfois un simple `vim.tiny`). `vim` fonctionne par **modes**.

| Mode | Accès | Usage |
|---|---|---|
| Normal | `Esc` | navigation et commandes |
| Insertion | `i`, `a`, `o` | saisir du texte |
| Commande | `:` | enregistrer, quitter, chercher/remplacer |
| Visuel | `v`, `V` | sélectionner |

```text
:w            enregistrer
:q            quitter
:wq   ou  ZZ  enregistrer et quitter
:q!           quitter sans enregistrer
/motif        rechercher (n pour le suivant)
:%s/a/b/g     remplacer partout
dd            supprimer la ligne        yy   copier la ligne      p   coller
u             annuler                   Ctrl+R   rétablir
gg  /  G      début / fin du fichier    :42  aller à la ligne 42
```

Pour apprendre : lancez `vimtutor` (fourni par le paquet complet `vim`, pas toujours par `vim-tiny`).

---

[← 07. Traitement de texte en ligne de commande](07-traitement-de-texte.md) · [Sommaire](../README.md) · [09. Utilisateurs et groupes →](../02-administration/09-utilisateurs-et-groupes.md)
