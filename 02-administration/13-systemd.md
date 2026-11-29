[← 12. Processus et tâches](12-processus.md) · [Sommaire](../README.md) · [14. Variables d'environnement et configuration du shell →](14-variables-et-shell.md)

---

# 13. systemd et les services

**systemd** est le système d'initialisation et le gestionnaire de services de la plupart des distributions actuelles. Il gère des **unités** (*units*) : services, minuteries, points de montage, cibles…

## 13.1 Gérer un service

```bash
sudo systemctl start nginx        # démarrer
sudo systemctl stop nginx         # arrêter
sudo systemctl restart nginx      # redémarrer
sudo systemctl reload nginx       # recharger la configuration sans coupure (si supporté)
sudo systemctl enable nginx       # démarrer automatiquement au boot
sudo systemctl disable nginx      # ne plus démarrer au boot
sudo systemctl enable --now nginx # activer ET démarrer immédiatement
systemctl status nginx            # état détaillé et dernières lignes de log
systemctl is-active nginx         # active / inactive / failed
systemctl is-enabled nginx        # enabled / disabled
sudo systemctl mask nginx         # interdire tout démarrage (même manuel)
```

## 13.2 Lister et diagnostiquer

```bash
systemctl list-units --type=service              # services chargés
systemctl list-unit-files --state=enabled        # services activés au démarrage
systemctl --failed                               # unités en échec
systemctl cat nginx                              # afficher le fichier d'unité
systemctl list-dependencies nginx                # dépendances
systemd-analyze blame                            # temps de démarrage par unité
```

## 13.3 Créer son propre service

Fichier `/etc/systemd/system/monapp.service` :

```ini
[Unit]
Description=Mon application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=monapp
Group=monapp
WorkingDirectory=/opt/monapp
EnvironmentFile=/etc/monapp/env
ExecStart=/opt/monapp/bin/monapp --port 8080
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload          # relire les fichiers d'unité (obligatoire après modification)
sudo systemctl enable --now monapp
systemctl status monapp
```

Pour modifier un service fourni par un paquet **sans toucher au fichier d'origine** :

```bash
sudo systemctl edit nginx             # crée un « drop-in » dans /etc/systemd/system/nginx.service.d/
```

## 13.4 Journaux d'un service

```bash
journalctl -u nginx                   # tous les logs du service
journalctl -u nginx -f                # en temps réel
journalctl -u nginx --since "1 hour ago"
journalctl -u nginx -n 50 --no-pager  # 50 dernières lignes
```

Voir aussi [§21](../04-exploitation-securite/21-journaux.md).

## 13.5 Cibles (*targets*)

Les cibles remplacent les anciens « runlevels ».

```bash
systemctl get-default                       # cible par défaut
sudo systemctl set-default multi-user.target  # mode texte multi-utilisateur
sudo systemctl isolate rescue.target        # passer en mode secours
```

---

[← 12. Processus et tâches](12-processus.md) · [Sommaire](../README.md) · [14. Variables d'environnement et configuration du shell →](14-variables-et-shell.md)
