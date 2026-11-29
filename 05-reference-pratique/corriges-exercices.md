[← 27. Exercices](27-exercices.md) · [Sommaire](../README.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)

---

# Corrigés des exercices

Ces propositions ne sont pas les seules solutions valables : essayez d'abord sans les lire, puis comparez. Les commandes des niveaux 5 et 6 détruisent des données : exécutez-les uniquement sur une VM jetable.

## Niveau 1 : fichiers et navigation

Chapitres utiles : [§2](../01-bases/02-terminal-et-shell.md), [§3](../01-bases/03-arborescence.md), [§4](../01-bases/04-fichiers-et-repertoires.md), [§5](../01-bases/05-lire-chercher-filtrer.md).

1. `mkdir -p tp/{docs,src,tests}`

2. ```bash
   touch tp/docs/{a,b,c}.txt
   for f in tp/docs/*.txt; do
       cp "$f" "tp/src/$(basename "$f" .txt).bak"
   done
   ```

3. `less /etc/passwd` puis `head -n 5 /etc/passwd`.

4. `find /etc -type f -name '*.conf' -mtime -30`

5. ```bash
   ln -s docs tp/lien          # cible relative résolue depuis tp/
   ls -l tp/lien
   readlink -f tp/lien         # doit afficher .../tp/docs
   ```
   Avec `ln -s tp/docs tp/lien`, le lien pointerait vers `tp/tp/docs` et serait cassé.

## Niveau 2 : texte et tubes

Chapitres utiles : [§5](../01-bases/05-lire-chercher-filtrer.md), [§6](../01-bases/06-redirections-et-tubes.md), [§7](../01-bases/07-traitement-de-texte.md).

6. `grep -c '/bin/bash$' /etc/passwd`

7. `awk -F: '$3 >= 1000 {print $1}' /etc/passwd`

8. `cut -d: -f7 /etc/passwd | sort -u`

9. `grep -oE '[[:alnum:]]+' access.log | sort | uniq -c | sort -rn | head`

10. ```bash
    cp f.txt f.txt.bak
    sed -i 's#http://#https://#g' f.txt
    ```
    Un `s/http/https/g` naïf transformerait les `https` existants en `httpss`.

## Niveau 3 : utilisateurs et permissions

Chapitres utiles : [§9](../02-administration/09-utilisateurs-et-groupes.md), [§10](../02-administration/10-permissions.md), [§11](../02-administration/11-paquets.md).

11. ```bash
    sudo groupadd equipe
    sudo useradd -m -s /bin/bash alice
    sudo useradd -m -s /bin/bash bob
    sudo passwd alice && sudo passwd bob
    sudo usermod -aG equipe alice
    sudo usermod -aG equipe bob
    ```

12. ```bash
    sudo mkdir -p /srv/partage
    sudo chgrp equipe /srv/partage
    sudo chmod 2770 /srv/partage     # setgid + rwx pour le groupe, rien pour les autres
    sudo setfacl -d -m g::rwx /srv/partage   # ou umask 002 pour les nouveaux fichiers
    ```
    Sans `umask 002` ni ACL, un fichier créé par `alice` serait en `0644` et `bob` ne pourrait pas l'écrire.

13. ```bash
    sudo useradd -m -s /bin/bash outsider
    sudo -u alice sh -c 'umask 002; echo test > /srv/partage/f_alice'
    sudo -u bob   sh -c 'echo ok >> /srv/partage/f_alice'
    sudo -u outsider cat /srv/partage/f_alice    # doit échouer
    ls -ld /srv/partage                          # groupe equipe, mode 2770
    ```

14. ```bash
    sudo visudo -f /etc/sudoers.d/bob-nginx
    # bob ALL=(root) /usr/bin/systemctl restart nginx
    sudo -u bob sudo -l
    ```
    Ajoutez `NOPASSWD:` seulement si vous assumez l'absence de mot de passe.

## Niveau 4 : services et planification

Chapitres utiles : [§13](../02-administration/13-systemd.md), [§15](../02-administration/15-scripts-bash.md), [§16](../02-administration/16-planification.md), [§21](../04-exploitation-securite/21-journaux.md).

15. ```bash
    sudo apt install -y nginx
    sudo systemctl enable --now nginx
    sudo ss -tulpn | grep ':80'
    curl -I http://localhost/
    ```

16. ```bash
    sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.bak
    # introduire une erreur de syntaxe dans le fichier, puis :
    sudo nginx -t
    sudo journalctl -u nginx -n 20
    # corriger, puis :
    sudo systemctl reload nginx
    ```

17. `/usr/local/bin/verif.sh` :
    ```bash
    #!/usr/bin/env bash
    set -e
    curl -fsS http://localhost/ > /dev/null
    ```
    `/etc/systemd/system/verif.service` :
    ```ini
    [Unit]
    Description=Vérification HTTP

    [Service]
    Type=simple
    ExecStart=/usr/local/bin/verif.sh
    Restart=on-failure
    RestartSec=10s

    [Install]
    WantedBy=multi-user.target
    ```
    Puis `sudo systemctl daemon-reload`, `sudo systemctl enable --now verif.service` et `journalctl -u verif -f`. Ne mettez **pas** de boucle infinie dans le script : `Restart=on-failure` gère déjà les relances.

18. Cron (table utilisateur) :
    ```cron
    */10 * * * * /usr/local/bin/script.sh >> "$HOME/script.log" 2>&1
    ```
    Timer systemd :
    ```ini
    [Timer]
    OnCalendar=*:0/10
    Persistent=true

    [Install]
    WantedBy=timers.target
    ```
    Puis `sudo systemctl daemon-reload` et `sudo systemctl enable --now verif.timer` (ou `OnUnitActiveSec=10min`).

## Niveau 5 : scripts et administration

Chapitres utiles : [§15](../02-administration/15-scripts-bash.md), [§19](../03-reseau-stockage/19-disques.md), [§22](../04-exploitation-securite/22-surveillance.md).

19. ```bash
    #!/usr/bin/env bash
    set -euo pipefail
    SOURCE="${1:?Usage: $0 <répertoire>}"
    [[ -d "$SOURCE" ]] || { echo "Introuvable : $SOURCE" >&2; exit 1; }
    DEST="$HOME/backups"; mkdir -p "$DEST"
    tar czf "$DEST/backup_$(date +%F_%H%M).tar.gz" "$SOURCE"
    find "$DEST" -name 'backup_*.tar.gz' -mtime +7 -print   # remplacer -print par -delete après vérification
    ```

20. ```bash
    uptime
    free -h
    df -h
    ps aux --sort=-%cpu | head -6
    last -n 20 | grep -i failed || sudo lastb -n 10
    ```

21. ```bash
    #!/usr/bin/env bash
    set -euo pipefail
    while IFS=';' read -r user group; do
        [[ -z "$user" ]] && continue
        sudo useradd -m -s /bin/bash "$user"
        sudo usermod -aG "$group" "$user"
    done < users.csv
    ```
    En production, validez les noms et testez l'existence du groupe avant création.

22. ⚠️ Toutes les données de `/dev/sdb` seront détruites.
    ```bash
    sudo parted /dev/sdb --script mklabel gpt mkpart primary 0% 100%
    sudo pvcreate /dev/sdb1
    sudo vgcreate vg_data /dev/sdb1
    sudo lvcreate -L 5G -n lv_projets vg_data
    sudo mkfs.ext4 /dev/vg_data/lv_projets
    sudo mkdir -p /projets
    UUID="$(sudo blkid -s UUID -o value /dev/vg_data/lv_projets)"
    echo "UUID=$UUID /projets ext4 defaults,nofail 0 2" | sudo tee -a /etc/fstab
    sudo findmnt --verify && sudo mount -a
    sudo lvextend -r -L +2G /dev/vg_data/lv_projets
    ```

## Niveau 6 : réseau et sécurité

Chapitres utiles : [§17](../03-reseau-stockage/17-reseau.md), [§18](../03-reseau-stockage/18-ssh.md), [§23](../04-exploitation-securite/23-securite.md).

23. ```bash
    ssh-keygen -t ed25519
    ssh-copy-id alice@serveur
    # sur le serveur, dans /etc/ssh/sshd_config.d/10-cle-seule.conf :
    # PasswordAuthentication no
    # KbdInteractiveAuthentication no
    # AuthenticationMethods publickey
    sudo sshd -t
    sudo sshd -T | grep -E 'passwordauthentication|kbdinteractiveauthentication|authenticationmethods'
    sudo systemctl reload ssh
    ```
    Testez une **nouvelle** connexion par clé dans un second terminal avant de fermer la session courante.

24. ```bash
    sudo ufw allow OpenSSH        # d'abord, pour ne pas se fermer la porte
    sudo ufw allow 80/tcp
    sudo ufw allow 443/tcp
    sudo ufw enable
    sudo ufw status verbose
    ```

25. `sudo ss -tulpn` puis, pour chaque ligne, identifiez le processus et sa justification, par exemple : `22` → `sshd` (administration), `80`/`443` → nginx (service web), `53` en `127.0.0.53` → `systemd-resolved` (DNS local). Désactivez ce qui n'est pas nécessaire avec `sudo systemctl disable --now service`.

26. ```bash
    sudo apt install -y fail2ban
    sudo systemctl enable --now fail2ban
    sudo fail2ban-client status sshd
    # depuis une autre machine : 3 connexions SSH avec un mauvais mot de passe
    sudo fail2ban-client status sshd
    sudo fail2ban-client set sshd banip IP_TEST
    sudo fail2ban-client set sshd unbanip IP_TEST
    ```

---

[← 27. Exercices](27-exercices.md) · [Sommaire](../README.md) · [28. Pour aller plus loin →](28-aller-plus-loin.md)
