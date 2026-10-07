{ pkgs, config, ... }:

{
  # Paquets pour l'utilisateur
  users.users.msimao.packages = with pkgs; [
    kdePackages.kate
    git
    vscodium
    localsend
    kitty
    btop
    swaylock
    fuzzel
    fastfetch
    smartmontools
    yazi
    nautilus
    udisks2
    libreoffice
    blanket
    gimp
    thunderbird
    nmap
    zellij
    unzip
    python3

    xwayland-satellite

    # lgtm
    docker
    kubectl
    kubernetes-helm
    minikube
    gnumake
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