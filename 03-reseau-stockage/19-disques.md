[← 18. SSH](18-ssh.md) · [Sommaire](../README.md) · [20. Archives et compression →](20-archives.md)

---

# 19. Disques, partitions et systèmes de fichiers

## 19.1 Observer

```bash
lsblk                       # arborescence des disques et partitions
lsblk -f                    # avec types de systèmes de fichiers et UUID
sudo blkid                  # UUID et types
df -h                       # espace utilisé / libre par point de montage
df -i                       # utilisation des inodes
du -sh /var/*               # taille des répertoires
findmnt                     # arbre des montages
sudo fdisk -l               # tables de partitions
```

Les disques apparaissent comme `/dev/sda`, `/dev/vda` (virtuel) ou `/dev/nvme0n1`, et leurs partitions `/dev/sda1`, `/dev/nvme0n1p1`…

## 19.2 Systèmes de fichiers courants

| Type | Usage |
|---|---|
| `ext4` | défaut historique, robuste et polyvalent |
| `xfs` | défaut RHEL, excellent pour les gros volumes |
| `btrfs` | instantanés, compression |
| `vfat` | clés USB et **partition EFI (FAT32 obligatoire)** |
| `exfat` | clés USB / cartes SD très volumineuses (pas d'ESP UEFI) |
| `tmpfs` | système de fichiers en RAM (`/run`, `/dev/shm`) |

## 19.3 Ajouter un disque : étapes complètes

> ⚠️ Vérifiez **deux fois** le nom du disque avec `lsblk` : ces opérations détruisent les données.

```bash
# 1. Identifier le nouveau disque (ici /dev/sdb)
lsblk

# 2. Créer une table de partitions GPT et une partition
sudo parted /dev/sdb --script mklabel gpt mkpart primary ext4 0% 100%

# 3. Créer le système de fichiers
sudo mkfs.ext4 /dev/sdb1

# 4. Monter
sudo mkdir -p /data
sudo mount /dev/sdb1 /data

# 5. Rendre le montage permanent : récupérer l'UUID
sudo blkid /dev/sdb1
```

Ajouter une ligne à `/etc/fstab` :

```text
UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx  /data  ext4  defaults,nofail  0  2
```

```bash
sudo mount -a            # teste le fstab : toute erreur doit être corrigée avant de redémarrer
sudo findmnt --verify    # vérification supplémentaire
```

Attention : `mount -a` ignore les points déjà montés. Si `/data` est encore monté (ligne 48), démontez-le avant de tester la nouvelle entrée : `sudo umount /data && sudo mount -a`. `findmnt --verify` reste utile sans démontage.

Une erreur dans `/etc/fstab` peut empêcher le démarrage : utilisez l'**UUID** (stable) plutôt que `/dev/sdb1` (qui peut changer) et l'option `nofail` pour les disques non critiques.

Démonter : `sudo umount /data` (si « target is busy », cherchez ce qui l'utilise avec `lsof +f -- /data`).

## 19.4 LVM : volumes logiques

**LVM** ajoute une couche de flexibilité : redimensionner des volumes à chaud, agréger plusieurs disques.

```text
Disques physiques → PV (Physical Volume) → VG (Volume Group) → LV (Logical Volume) → système de fichiers
```

> ⚠️ Même prudence qu'en §19.3 : `pvcreate` écrit des métadonnées et **détruit les données existantes** sur les disques ciblés. Vérifiez les noms avec `lsblk` avant de valider.

```bash
sudo pvcreate /dev/sdb /dev/sdc        # initialiser des disques
sudo vgcreate vg_data /dev/sdb /dev/sdc
sudo lvcreate -L 50G -n lv_projets vg_data
sudo mkfs.ext4 /dev/vg_data/lv_projets
sudo mkdir -p /projets
sudo mount /dev/vg_data/lv_projets /projets

# Agrandir un volume ET son système de fichiers en une commande
sudo lvextend -r -L +10G /dev/vg_data/lv_projets

pvs ; vgs ; lvs                         # état des volumes
```

## 19.5 Swap

```bash
swapon --show
free -h
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
# Persistant, dans /etc/fstab :  /swapfile none swap sw 0 0
```

## 19.6 Vérification et réparation

```bash
sudo umount /dev/sdb1
sudo fsck -f /dev/sdb1        # jamais sur un système de fichiers monté
```

---

[← 18. SSH](18-ssh.md) · [Sommaire](../README.md) · [20. Archives et compression →](20-archives.md)
