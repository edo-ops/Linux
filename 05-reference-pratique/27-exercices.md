[← 26. Aide-mémoire](26-aide-memoire.md) · [Sommaire](../README.md) · [Corrigés](corriges-exercices.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)

---

# 27. Exercices

Les niveaux 1 à 3 fonctionnent dans un simple conteneur. Les niveaux 4 à 6 exigent une **machine virtuelle Debian/Ubuntu avec accès root** : systemd, LVM, pare-feu et une seconde machine sont nécessaires. Travaillez sur une VM jetable : certaines manipulations détruisent des données. Les pistes et solutions sont dans [corriges-exercices.md](corriges-exercices.md).

## Niveau 1 : fichiers et navigation

Chapitres utiles : [§2](../01-bases/02-terminal-et-shell.md), [§3](../01-bases/03-arborescence.md), [§4](../01-bases/04-fichiers-et-repertoires.md), [§5](../01-bases/05-lire-chercher-filtrer.md).

1. Créez l'arborescence `tp/{docs,src,tests}` en une seule commande.
2. Créez trois fichiers dans `tp/docs`, puis copiez-les dans `tp/src` avec l'extension `.bak`.
3. Affichez le contenu de `/etc/passwd` page par page, puis uniquement ses 5 premières lignes.
4. Trouvez tous les fichiers `.conf` de `/etc` modifiés depuis moins de 30 jours.
5. Créez un lien symbolique `tp/lien` vers `tp/docs` avec une cible **relative correcte** (`ln -s docs tp/lien` depuis la racine du TP), puis vérifiez avec `ls -l tp/lien` et `readlink -f tp/lien`.

## Niveau 2 : texte et tubes

Chapitres utiles : [§5](../01-bases/05-lire-chercher-filtrer.md), [§6](../01-bases/06-redirections-et-tubes.md), [§7](../01-bases/07-traitement-de-texte.md).

6. Comptez le nombre d'utilisateurs ayant `/bin/bash` pour shell dans `/etc/passwd`.
7. Affichez les noms des utilisateurs dont l'UID est supérieur ou égal à 1000.
8. Produisez la liste triée, sans doublons, des shells présents dans `/etc/passwd`.
9. À partir d'un fichier de log, comptez les occurrences de chaque mot et affichez les 5 plus fréquents.
10. Remplacez toutes les occurrences de `http` par `https` dans un fichier, en gardant une copie de sauvegarde.

## Niveau 3 : utilisateurs et permissions

Chapitres utiles : [§9](../02-administration/09-utilisateurs-et-groupes.md), [§10](../02-administration/10-permissions.md), [§11](../02-administration/11-paquets.md).

11. Créez les utilisateurs `alice` et `bob` et le groupe `equipe` ; ajoutez-les au groupe.
12. Créez `/srv/partage`, propriété du groupe `equipe`, où les membres peuvent écrire, où les nouveaux fichiers héritent du groupe (bit setgid), et où personne d'autre n'a accès. Prévoyez `umask 002` ou une ACL par défaut : avec `umask 022`, `bob` ne pourrait pas modifier le fichier créé par `alice`.
13. Vérifiez qu'`alice` peut créer un fichier que `bob` peut modifier, mais qu'un utilisateur extérieur ne peut rien lire.
14. Donnez à `bob` un droit `sudo` limité à `systemctl restart nginx` seulement.

## Niveau 4 : services et planification

Chapitres utiles : [§13](../02-administration/13-systemd.md), [§15](../02-administration/15-scripts-bash.md), [§16](../02-administration/16-planification.md), [§21](../04-exploitation-securite/21-journaux.md).

15. Installez `nginx`, activez-le au démarrage, puis vérifiez avec `systemctl` et `ss` qu'il écoute sur le port 80.
16. Provoquez une erreur volontaire dans sa configuration, repérez-la avec `nginx -t` et `journalctl`, puis corrigez-la.
17. Écrivez un service systemd qui lance un script de vérification (une seule exécution), redémarre en cas d'échec (`Restart=on-failure`) et consultez ses logs.
18. Programmez avec `cron` puis avec un timer systemd l'exécution d'un script toutes les 10 minutes.

## Niveau 5 : scripts et administration

Chapitres utiles : [§15](../02-administration/15-scripts-bash.md), [§19](../03-reseau-stockage/19-disques.md), [§22](../04-exploitation-securite/22-surveillance.md).

19. Écrivez un script qui sauvegarde un répertoire passé en argument dans une archive datée, vérifie que l'argument existe, et supprime les archives de plus de 7 jours.
20. Écrivez un script qui affiche un rapport : charge, mémoire, espace disque, 5 processus les plus gourmands, dernières connexions échouées.
21. Écrivez un script qui crée une liste d'utilisateurs depuis un fichier CSV (nom, groupe).
22. ⚠️ Sur un disque virtuel **jetable** : créez une partition, un PV/VG/LV, formatez le LV en ext4, montez-le de façon permanente via son UUID, puis étendez le LV de 2 G avec `lvextend -r` (voir [§19.4](../03-reseau-stockage/19-disques.md)).

## Niveau 6 : réseau et sécurité

Chapitres utiles : [§17](../03-reseau-stockage/17-reseau.md), [§18](../03-reseau-stockage/18-ssh.md), [§23](../04-exploitation-securite/23-securite.md).

23. Configurez l'authentification SSH par clé, puis désactivez l'authentification par mot de passe (en gardant une session de secours ouverte).
24. Mettez en place un pare-feu qui n'autorise que SSH et HTTP/HTTPS.
25. Listez les ports en écoute et justifiez, pour chacun, le processus et la raison de son exposition.
26. Installez `fail2ban`, provoquez volontairement plusieurs échecs de connexion SSH depuis une autre machine et vérifiez le bannissement.

Pour un projet complet réunissant tous ces services, passez au [TP final](../06-projet-final/29-tp-final.md).

---

[← 26. Aide-mémoire](26-aide-memoire.md) · [Sommaire](../README.md) · [Corrigés](corriges-exercices.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)
