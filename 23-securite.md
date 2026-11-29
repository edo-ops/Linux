[← 22. Surveillance et performances](22-surveillance.md) · [Sommaire](README.md) · [24. Démarrage du système →](24-demarrage.md)

---

# 23. Sécurité de base

## 23.1 Principes

1. **Moindre privilège** : chaque utilisateur et chaque service n'a que les droits nécessaires.
2. **Surface d'attaque réduite** : n'installez et n'exposez que ce qui est utile.
3. **Mises à jour régulières**.
4. **Défense en profondeur** : pare-feu, SSH durci, permissions, surveillance.
5. **Traçabilité** : conservez et lisez les logs.

## 23.2 Check-list de durcissement d'un serveur

- [ ] Mises à jour appliquées (`apt update && apt upgrade`), idéalement automatiques pour la sécurité : `sudo apt install unattended-upgrades`.
- [ ] Connexion SSH par **clé uniquement**, `root` interdit (voir [§18.5](18-ssh.md#185-durcir-le-serveur-ssh)).
- [ ] Pare-feu actif, seuls les ports nécessaires ouverts.
- [ ] Utilisateurs nominatifs avec `sudo`, pas de comptes partagés.
- [ ] Services inutiles désactivés (`systemctl list-unit-files --state=enabled`).
- [ ] Ports en écoute vérifiés (`ss -tulpn`).
- [ ] Permissions des fichiers sensibles contrôlées (`/etc/shadow` en `640`, clés privées en `600`).
- [ ] Logs surveillés et sauvegardés.
- [ ] Sauvegardes **testées** (une sauvegarde jamais restaurée n'est pas une sauvegarde).
- [ ] Synchronisation d'horloge active (`timedatectl`).

## 23.3 Outils utiles

```bash
sudo apt install fail2ban         # bannit les IP qui échouent trop souvent à s'authentifier
sudo fail2ban-client status sshd

sudo apt install lynis            # audit de sécurité
sudo lynis audit system

sudo apt install auditd           # audit des accès et modifications de fichiers
find / -perm -4000 -type f 2>/dev/null     # lister les binaires setuid
find / -xdev -type f -perm -0002 2>/dev/null   # fichiers modifiables par tous
```

## 23.4 Modules de sécurité obligatoires (MAC)

- **AppArmor** (Ubuntu, Debian, SUSE) : `sudo aa-status`.
- **SELinux** (Red Hat, Fedora) : `getenforce`, `sudo setenforce 0` (temporaire, pour tester), `ausearch -m avc -ts recent`.

Ne désactivez pas ces mécanismes par réflexe : lisez les journaux pour comprendre ce qui est bloqué et adaptez la politique.

## 23.5 Mots de passe et secrets

- Utilisez un gestionnaire de mots de passe et des mots de passe longs et uniques.
- Ne mettez jamais de secrets dans l'historique shell : préfixez la commande d'un espace (selon `HISTCONTROL=ignorespace`) ou lisez le secret avec `read -s`.
- Ne commitez jamais de mots de passe, de clés ou de jetons dans Git ; utilisez un fichier `.gitignore` et un gestionnaire de secrets.

---

[← 22. Surveillance et performances](22-surveillance.md) · [Sommaire](README.md) · [24. Démarrage du système →](24-demarrage.md)
