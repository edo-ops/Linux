[← 23. Sécurité de base](23-securite.md) · [Sommaire](README.md) · [25. Méthode de dépannage →](25-depannage.md)

---

# 24. Démarrage du système

## 24.1 Les étapes

```text
1. Firmware (BIOS ou UEFI)   → teste le matériel, trouve le disque de démarrage
2. Chargeur (GRUB)           → affiche le menu, charge le noyau et l'initramfs
3. Noyau Linux               → initialise le matériel, monte le système de fichiers racine
4. systemd (PID 1)           → démarre les services selon la cible par défaut
5. Connexion                 → console, gestionnaire graphique ou SSH
```

## 24.2 Commandes utiles

```bash
systemd-analyze                   # durée totale du démarrage
systemd-analyze blame             # unités les plus lentes
systemd-analyze critical-chain    # chaîne critique
journalctl -b                     # logs du boot courant
dmesg                             # messages du noyau
ls /boot                          # noyaux et initramfs installés
```

## 24.3 GRUB

Configuration dans `/etc/default/grub`, puis :

```bash
sudo update-grub                          # Debian / Ubuntu
sudo grub2-mkconfig -o /boot/grub2/grub.cfg   # Red Hat (chemin variable selon UEFI/BIOS)
```

Au menu GRUB, la touche `e` permet d'éditer temporairement les paramètres de démarrage, par exemple pour entrer en mode secours.

## 24.4 Arrêt et redémarrage

```bash
sudo shutdown -h now        # arrêter immédiatement
sudo shutdown -r +10 "Maintenance"   # redémarrer dans 10 minutes
sudo shutdown -c            # annuler
sudo reboot
sudo poweroff
```

---

[← 23. Sécurité de base](23-securite.md) · [Sommaire](README.md) · [25. Méthode de dépannage →](25-depannage.md)
