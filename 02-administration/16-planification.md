[← 15. Scripts Bash](15-scripts-bash.md) · [Sommaire](../README.md) · [17. Réseau →](../03-reseau-stockage/17-reseau.md)

---

# 16. Planification de tâches

## 16.1 `cron`

```bash
crontab -e          # éditer sa table cron
crontab -l          # afficher
crontab -r          # supprimer (attention : sans confirmation)
sudo crontab -u alice -l
```

Format :

```text
┌───────── minute (0-59)
│ ┌─────── heure (0-23)
│ │ ┌───── jour du mois (1-31)
│ │ │ ┌─── mois (1-12)
│ │ │ │ ┌─ jour de la semaine (0-7, 0 et 7 = dimanche)
│ │ │ │ │
* * * * *  commande
```

```cron
# Tous les jours à 02h30
30 2 * * *   /usr/local/bin/sauvegarde.sh >> /var/log/sauvegarde.log 2>&1
# Toutes les 5 minutes
*/5 * * * *  /usr/local/bin/verif.sh
# Du lundi au vendredi à 8h
0 8 * * 1-5  /usr/local/bin/rapport.sh
# Au démarrage
@reboot      /usr/local/bin/init.sh
```

Notes : `cron` a un `PATH` minimal, donc utilisez des **chemins absolus** ; redirigez toujours les sorties. Des répertoires prêts à l'emploi existent : `/etc/cron.daily/`, `/etc/cron.hourly/`, etc.

## 16.2 Minuteries systemd (*timers*)

Alternative moderne, avec journalisation intégrée et rattrapage des exécutions manquées.

`/etc/systemd/system/sauvegarde.service` :

```ini
[Unit]
Description=Sauvegarde quotidienne

[Service]
Type=oneshot
ExecStart=/usr/local/bin/sauvegarde.sh /etc
```

`/etc/systemd/system/sauvegarde.timer` :

```ini
[Unit]
Description=Planification de la sauvegarde

[Timer]
OnCalendar=*-*-* 02:30:00
Persistent=true

[Install]
WantedBy=timers.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now sauvegarde.timer
systemctl list-timers
```

## 16.3 `at` : exécution unique

```bash
echo "/usr/local/bin/script.sh" | at 23:00
atq        # liste des tâches en attente
atrm 3     # supprimer la tâche 3
```

---

[← 15. Scripts Bash](15-scripts-bash.md) · [Sommaire](../README.md) · [17. Réseau →](../03-reseau-stockage/17-reseau.md)
