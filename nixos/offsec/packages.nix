{ pkgs, config, inputs, ... }:

{
  # imports = [
  #   ./windows.nix
  # ];

  # Paquets pour l'utilisateur
  users.users.pwn.packages = with pkgs; [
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
    libinput
    openvpn
    zellij

    # password
    hashcat
    john
    rockyou

    # brute forces
    ffuf
    seclists

    # web
    gobuster
    # inputs.burpsuite.packages.${pkgs.system}.burpsuite
    burpsuite
    sqlmap
    jwt-hack

    # tunnelling
    chisel
    ligolo-ng

    # note
    cherrytree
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