[← 20. Archives et compression](20-archives.md) · [Sommaire](README.md) · [22. Surveillance et performances →](22-surveillance.md)

---

# 21. Journaux et logs

## 21.1 Emplacements classiques

| Fichier | Contenu |
|---|---|
| `/var/log/syslog` (Debian) / `/var/log/messages` (Red Hat) | journal général |
| `/var/log/auth.log` (Debian) / `/var/log/secure` (Red Hat) | authentifications, `sudo`, SSH |
| `/var/log/kern.log` | messages du noyau |
| `/var/log/dpkg.log`, `/var/log/apt/` | installations de paquets |
| `/var/log/nginx/`, `/var/log/apache2/` | journaux des serveurs web |

## 21.2 `journalctl` (systemd)

```bash
journalctl                           # tout le journal
journalctl -b                        # depuis le dernier démarrage
journalctl -b -1                     # démarrage précédent
journalctl -f                        # suivi en temps réel
journalctl -u ssh                    # un service
journalctl -p err                    # priorité erreur et plus grave
journalctl --since "2026-11-29 08:00" --until "2026-11-29 09:00"
journalctl --since yesterday
journalctl -k                        # messages du noyau
journalctl _PID=1234                 # un processus donné
journalctl --disk-usage              # espace occupé
sudo journalctl --vacuum-time=14d    # purger au-delà de 14 jours
```

Pour que le journal survive aux redémarrages, créez `/var/log/journal` (ou `Storage=persistent` dans `/etc/systemd/journald.conf`).

## 21.3 Analyse rapide

```bash
grep "Failed password" /var/log/auth.log | tail
awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head
dmesg -T | tail -n 30              # messages du noyau avec horodatage lisible
```

## 21.4 Rotation avec `logrotate`

`logrotate` évite que les logs ne remplissent le disque. Exemple `/etc/logrotate.d/monapp` :

```text
/var/log/monapp/*.log {
    daily
    rotate 14
    compress
    delaycompress
    missingok
    notifempty
    create 0640 monapp adm
    postrotate
        systemctl reload monapp > /dev/null 2>&1 || true
    endscript
}
```

Test sans exécuter : `sudo logrotate -d /etc/logrotate.d/monapp`.

---

[← 20. Archives et compression](20-archives.md) · [Sommaire](README.md) · [22. Surveillance et performances →](22-surveillance.md)
