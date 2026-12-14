# config_nixOS
 
Configuration NixOS (flake) pour deux machines :
 
| Hôte | Rôle |
|---|---|
| `msimao` | Machine physique principale. Héberge libvirt/KVM et lance la VM. |
| `offsec` | VM invitée (libvirt, nommée `nixoff` dans virt-manager) pour pentest / CTF / bug bounty. |
 
Stack : NixOS unstable, home-manager, niri, noctalia.
 
## Structure
 
```
.
├── flake.nix                  # définit msimao et offsec via mkHost
├── flake.lock
├── hosts/
│   ├── msimao/                # spécifique à la machine physique
│   │   ├── msimao.nix         # point d'entrée
│   │   ├── hardware-configuration.nix
│   │   ├── hardware.nix
│   │   ├── libvirt.nix        # virtualisation côté hôte
│   │   ├── packages.nix
│   │   ├── home.nix
│   │   └── noctalia/
│   └── offsec/                # spécifique à la VM
│       ├── offsec.nix         # point d'entrée
│       ├── hardware-configuration.nix   # généré dans la VM
│       ├── environment.nix
│       ├── packages.nix       # outils de pentest
│       ├── home.nix
│       └── noctalia/
└── modules/
    ├── system/                # partagé entre les deux hôtes
    │   ├── configuration.nix  # base : nix, locale, zsh, nh, portals
    │   ├── desktop.nix
    │   ├── env.nix
    │   └── services.nix
    └── home/                  # home-manager partagé
        ├── home.nix           # zsh, alias, etc.
        ├── kitty/
        └── niri/config.kdl
```
 
## Commandes courantes
 
Alias définis dans `modules/home/home.nix` (zsh) :
 
| Alias | Commande |
|---|---|
| `nhs` | `nh os switch ~/config_nixOS` |
| `nht` | `nh os test ~/config_nixOS` |
| `nhb` | `nh os boot ~/config_nixOS` |
| `nhu` | `nh os switch --update ~/config_nixOS` |
| `nhc` | `nh clean all --keep 20 --keep-since 7d` |
 
Sans alias :
 
```bash
sudo nixos-rebuild switch --flake .#msimao
sudo nixos-rebuild switch --flake .#offsec
```
 
> Un flake ignore les fichiers non suivis par git : toujours faire `git add -A` avant de rebuild.
 
## Installer `msimao` (hôte)
 
```bash
git clone <URL_DU_DEPOT> ~/config_nixOS
cd ~/config_nixOS
nixos-generate-config --show-hardware-config > hosts/msimao/hardware-configuration.nix
git add -A
sudo nixos-rebuild switch --flake .#msimao
```
 
Puis reboot
 
### Activer le réseau libvirt
 
```bash
virsh -c qemu:///system net-start default
```
 
Vérification : `virsh -c qemu:///system net-list --all` doit afficher `active`.
 
## Recréer la VM `offsec`
 
### 1. Créer la VM dans virt-manager
 
- ISO NixOS (installeur graphique ou minimal) dans un CD-ROM SATA.
- 8 Go de RAM minimum, 4 CPU, disque qcow2 de 60 Go ou plus.
- Réseau : `default` (NAT), modèle virtio.
- **Vidéo : Virtio avec accélération 3D** (obligatoire pour niri).
- **Affichage Spice : écoute « Aucune », OpenGL activé.**
 
### 2. Installer le système de base
 
Installer NixOS avec l'installeur de l'ISO (la VM actuelle est en BIOS avec GRUB sur `/dev/vda`), puis redémarrer sur le système installé.
 
### 3. Appliquer la config `offsec`
 
```bash
nix-shell -p git
git clone <URL_DU_DEPOT> ~/config_nixOS
cd ~/config_nixOS
nixos-generate-config --show-hardware-config > hosts/offsec/hardware-configuration.nix
git add -A
sudo nixos-rebuild boot --flake .#offsec
reboot
```
 
Vérifier que `hardware-configuration.nix` contient bien `fileSystems."/"`, sinon le build échoue.
 
Utilisateur par défaut : `pwn` (mot de passe initial `pwn`, à changer).
 
### 4. Lancer la VM depuis le terminal de l'hôte
 
```bash
virsh -c qemu:///system start nixoff
virt-viewer --connect qemu:///system --wait nixoff
```
 
## Fichiers de la VM
 
| Élément | Emplacement |
|---|---|
| Disque | `/var/lib/libvirt/images/nixoff.qcow2` |
| Définition XML | `/var/lib/libvirt/qemu/nixoff.xml` (ne pas éditer à la main, utiliser `virsh edit nixoff`) |
| Export du XML | `virsh dumpxml --inactive nixoff` |
 
Pour sauvegarder la VM : le `.qcow2` **et** le XML. Retirer `uuid` et `mac` du XML avant de le committer.
 
## Dépannage
 
| Problème | Cause / solution |
|---|---|
| `network 'default' is not active` | `virsh -c qemu:///system net-start default` puis `net-autostart default` |
| Écran noir après login dans la VM | Pas de 3D : activer Virtio + accélération 3D + Spice OpenGL |
| Tout est gros dans la VM | Résolution 1280×800 par défaut. Fixer le mode de `Virtual-1` dans la config niri d'`offsec` |
| Activation échoue avec `smartd` | Pas de SMART en VM : `services.smartd.enable = false` sur `offsec` |
| `nh` : `nixos-config was not found` | `nh` ne trouve pas le flake : utiliser les alias avec le chemin, ou `programs.nh.flake` côté système |
| `git config` : `Read-only` | Git est géré par home-manager : le déclarer dans `programs.git` |
| `file not found` sur un fichier du flake | Fichier non suivi par git : `git add` |
 
## Bonnes pratiques
 
- Faire un snapshot de la VM après l'installation et avant les sessions risquées :
  `virsh snapshot-create-as nixoff clean-install`
- Cibles vulnérables : réseau libvirt **isolé** (sans `<forward>`), jamais sur le NAT ou le LAN.
- VPN (HTB, TryHackMe) : lancé **dans** la VM, pas sur l'hôte.
- Ne pas partager de dossier de l'hôte en écriture avec la VM.
- Changer le mot de passe `pwn` avant d'activer SSH.
 
