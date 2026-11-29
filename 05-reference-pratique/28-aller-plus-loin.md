[← 27. Exercices](27-exercices.md) · [Sommaire](../README.md) · [Corrigés](corriges-exercices.md) · [29. TP final →](../06-projet-final/29-tp-final.md)

---

# 28. Pour aller plus loin

**Documentation**

- Pages de manuel : `man`, `man 7 hier` (hiérarchie du système de fichiers), `man 7 signal`.
- [The Linux Documentation Project](https://tldp.org/)
- [Documentation Debian](https://www.debian.org/doc/), [Ubuntu Server](https://ubuntu.com/server/docs), [Red Hat](https://docs.redhat.com/)
- [Arch Wiki](https://wiki.archlinux.org/) : excellente référence, utile quelle que soit la distribution.
- `explainshell.com` : décompose une commande et explique chaque option.
- `tldr` (paquet `tldr`) : exemples concis pour chaque commande.

**Entraînement**

- [OverTheWire : Bandit](https://overthewire.org/wargames/bandit/) : apprendre le shell et SSH en jouant.
- Montez des machines virtuelles jetables : **VirtualBox**, **libvirt/virt-manager** ou des conteneurs **LXC**.
- Pratiquez le dépannage : cassez volontairement un service (mauvais `fstab`, port occupé, service désactivé), puis réparez-le en suivant la [méthode du chapitre 25](../04-exploitation-securite/25-depannage.md).
- Reconstruisez un petit serveur complet depuis zéro : utilisateurs, SSH par clé, pare-feu, sauvegardes, surveillance.

**Parcours suggérés**

- **Administration** : systemd avancé (drop-ins, timers), stockage (RAID, LUKS, Btrfs), sauvegardes `restic`/`borg`, réseau IPv6.
- **DevOps** : Git, Docker/Podman, Ansible, Terraform, pipelines CI, infrastructure immuable.
- **Sécurité** : AppArmor/SELinux, `auditd`, durcissement CIS, fail2ban, rotation des secrets, réponse à incident.
- **Certifications** : LPIC-1, RHCSA, Linux Foundation LFCS.

**Sujets suivants**

- Bases de données : **PostgreSQL**, **MariaDB**.
- Supervision : **Prometheus**, **Grafana**, **Zabbix**.
- Reverse-proxy et serveurs web : **HAProxy**, **Apache** (nginx est déjà abordé dans le cours).
- Haute disponibilité : **keepalived**, clusters Pacemaker/Corosync.
- Noyau : compilation, modules, sysctl, eBPF.

---

[← 27. Exercices](27-exercices.md) · [Sommaire](../README.md) · [Corrigés](corriges-exercices.md) · [29. TP final →](../06-projet-final/29-tp-final.md)
