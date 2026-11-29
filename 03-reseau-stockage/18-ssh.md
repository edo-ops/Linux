[← 17. Réseau](17-reseau.md) · [Sommaire](../README.md) · [19. Disques, partitions et systèmes de fichiers →](19-disques.md)

---

# 18. SSH

**SSH** (*Secure Shell*) permet de se connecter à une machine distante et de transférer des fichiers de façon chiffrée.

## 18.1 Connexion

```bash
ssh alice@serveur.exemple.org
ssh -p 2222 alice@serveur.exemple.org        # port non standard
ssh -i ~/.ssh/ma_cle alice@serveur           # clé précise
ssh alice@serveur 'uptime && df -h'          # exécuter une commande à distance
ssh -L 8080:localhost:80 alice@serveur       # redirection de port locale (tunnel)
ssh -J bastion alice@interne                 # rebond via un bastion (ProxyJump)
```

## 18.2 Authentification par clé

Plus sûre et plus pratique que le mot de passe.

```bash
ssh-keygen -t ed25519 -C "alice@portable"    # génère ~/.ssh/id_ed25519 (privée) et .pub (publique)
ssh-copy-id alice@serveur                    # installe la clé publique sur le serveur
```

- La clé **privée** ne quitte jamais votre machine ; protégez-la par une **passphrase**.
- La clé **publique** est placée dans `~/.ssh/authorized_keys` sur le serveur.
- Droits requis : `~/.ssh` en `700`, `authorized_keys` et les clés privées en `600`.

```bash
eval "$(ssh-agent)"        # démarrer un agent pour ne saisir la passphrase qu'une fois
ssh-add ~/.ssh/id_ed25519
```

## 18.3 Fichier `~/.ssh/config`

```text
Host prod
    HostName 203.0.113.10
    User alice
    Port 2222
    IdentityFile ~/.ssh/id_ed25519

Host *.interne
    ProxyJump bastion
```

On se connecte alors simplement avec `ssh prod`.

## 18.4 Transfert de fichiers

```bash
scp fichier.txt alice@serveur:/tmp/                 # copier vers le serveur
scp alice@serveur:/var/log/syslog ./                # copier depuis le serveur
scp -r dossier/ alice@serveur:/home/alice/

rsync -avz --progress dossier/ alice@serveur:/sauvegardes/dossier/
rsync -avz --delete source/ destination/            # miroir (supprime ce qui n'existe plus à la source)
rsync -avzn source/ destination/                    # -n : simulation
sftp alice@serveur                                  # session interactive de transfert
```

Avec `rsync`, la présence ou non d'un `/` final sur la source change le résultat : `source/` copie **le contenu**, `source` copie **le répertoire lui-même**.

## 18.5 Durcir le serveur SSH

Fichier `/etc/ssh/sshd_config` (ou un fichier dans `/etc/ssh/sshd_config.d/`) :

```text
PermitRootLogin no
PubkeyAuthentication yes
PasswordAuthentication no
KbdInteractiveAuthentication no
AuthenticationMethods publickey
AllowUsers alice bob
MaxAuthTries 3
```

```bash
sudo sshd -t                       # vérifier la syntaxe AVANT de recharger
sudo sshd -T | grep -E 'passwordauthentication|kbdinteractiveauthentication|authenticationmethods'
sudo systemctl reload ssh          # le service s'appelle « sshd » sous Red Hat
```

Vérifiez la configuration **effective** avec `sshd -T` : les fichiers de `/etc/ssh/sshd_config.d/` sont également lus et une directive qui y figure peut outrepasser `sshd_config`. `AuthenticationMethods publickey` est la formulation la plus stricte pour imposer la clé.

> ⚠️ Gardez une session ouverte pendant que vous testez une nouvelle connexion dans un second terminal, pour ne pas vous enfermer dehors.

---

[← 17. Réseau](17-reseau.md) · [Sommaire](../README.md) · [19. Disques, partitions et systèmes de fichiers →](19-disques.md)
