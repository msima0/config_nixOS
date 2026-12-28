{ pkgs, config, ... }:

{
  # Paquets pour l'utilisateur
  users.users.msimao.packages = with pkgs; [
    kdePackages.kate

    # Développement
    vscodium
    git
    python3
    gnumake
    nodejs
    virt-viewer

    # DevOps
    docker
    kubectl
    kubernetes-helm
    minikube
    k9s

    # Terminal
    kitty
    zellij

    # Outils système
    tree
    btop
    fastfetch
    smartmontools
    udisks2
    unzip
    jq

    # Gestion de fichiers
    yazi
    nautilus

    # Réseau
    iproute2
    nmap
    localsend
    tor-browser

    # Environnement Wayland
    swaylock
    fuzzel
    xwayland-satellite

    # Applications
    bitwarden-desktop
    libreoffice
    thunderbird
    blanket
    gimp
    kdePackages.okular

    # ocr
    grim
    slurp
    tesseract

    # ── Reverse / pwn ─────────────────────────────
    ghidra
    radare2
    cutter
    gdb
    gef
    file
    binutils
    ltrace
    strace
  ];

  # Paquets pour tout le système
  environment.systemPackages = with pkgs; [
    # vim
    # wget
  ];

  # Autoriser les paquets non libres (ex: NVIDIA, Discord, etc.)
  nixpkgs.config.allowUnfree = true;

  # Firefox (généralement system-wide)
  programs.firefox.enable = true;
}