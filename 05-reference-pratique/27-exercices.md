[← 26. Aide-mémoire](26-aide-memoire.md) · [Sommaire](../README.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)

---

# 27. Exercices

Les exercices ne dépendent d'aucune infrastructure particulière : une machine ou un conteneur Linux suffit.

## Niveau 1 : fichiers et navigation

1. Créez l'arborescence `tp/{docs,src,tests}` en une seule commande.
2. Créez trois fichiers dans `tp/docs`, puis copiez-les dans `tp/src` avec l'extension `.bak`.
3. Affichez le contenu de `/etc/passwd` page par page, puis uniquement ses 5 premières lignes.
4. Trouvez tous les fichiers `.conf` de `/etc` modifiés depuis moins de 30 jours.
5. Créez un lien symbolique `tp/lien` vers `tp/docs` et vérifiez-le avec `ls -l`.

## Niveau 2 : texte et tubes

6. Comptez le nombre d'utilisateurs ayant `/bin/bash` pour shell dans `/etc/passwd`.
7. Affichez les noms des utilisateurs dont l'UID est supérieur ou égal à 1000.
8. Produisez la liste triée, sans doublons, des shells présents dans `/etc/passwd`.
9. À partir d'un fichier de log, comptez les occurrences de chaque mot et affichez les 5 plus fréquents.
10. Remplacez toutes les occurrences de `http` par `https` dans un fichier, en gardant une copie de sauvegarde.

## Niveau 3 : utilisateurs et permissions

11. Créez les utilisateurs `alice` et `bob` et le groupe `equipe` ; ajoutez-les au groupe.
12. Créez `/srv/partage`, propriété du groupe `equipe`, où les membres peuvent écrire, où les nouveaux fichiers héritent du groupe, et où personne d'autre n'a accès.
13. Vérifiez qu'`alice` peut créer un fichier que `bob` peut modifier, mais qu'un utilisateur extérieur ne peut rien lire.
14. Donnez à `bob` un droit `sudo` limité à `systemctl restart nginx` seulement.

## Niveau 4 : services et planification

15. Installez `nginx`, activez-le au démarrage, puis vérifiez avec `systemctl` et `ss` qu'il écoute sur le port 80.
16. Provoquez une erreur volontaire dans sa configuration, repérez-la avec `nginx -t` et `journalctl`, puis corrigez-la.
17. Écrivez un service systemd qui lance un petit script en boucle, redémarre en cas d'échec, et consultez ses logs.
18. Programmez avec `cron` puis avec un timer systemd l'exécution d'un script toutes les 10 minutes.

## Niveau 5 : scripts et administration

19. Écrivez un script qui sauvegarde un répertoire passé en argument dans une archive datée, vérifie que l'argument existe, et supprime les archives de plus de 7 jours.
20. Écrivez un script qui affiche un rapport : charge, mémoire, espace disque, 5 processus les plus gourmands, dernières connexions échouées.
21. Écrivez un script qui crée une liste d'utilisateurs depuis un fichier CSV (nom, groupe).
22. Ajoutez un disque virtuel, partitionnez-le, formatez-le, montez-le de façon permanente via son UUID, puis étendez-le avec LVM.

## Niveau 6 : réseau et sécurité

23. Configurez l'authentification SSH par clé, puis désactivez l'authentification par mot de passe (en gardant une session de secours ouverte).
24. Mettez en place un pare-feu qui n'autorise que SSH et HTTP/HTTPS.
25. Listez les ports en écoute et justifiez, pour chacun, le processus et la raison de son exposition.
26. Installez `fail2ban`, provoquez volontairement plusieurs échecs de connexion SSH depuis une autre machine et vérifiez le bannissement.

---

[← 26. Aide-mémoire](26-aide-memoire.md) · [Sommaire](../README.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)
