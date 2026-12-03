{ config, pkgs, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    ./virtual.nix
    ./environment.nix
  ];

  nixpkgs.config.allowUnfree = true;
  networking.hostName = "offsec";

  fonts.packages = with pkgs; [
    dejavu_fonts
    noto-fonts
  ];

  systemd.services.reaction.serviceConfig = {
    CapabilityBoundingSet = [
      "CAP_NET_ADMIN"
      "CAP_NET_RAW"
      "CAP_DAC_READ_SEARCH"
    ];
    AmbientCapabilities = [
      "CAP_NET_ADMIN"
      "CAP_NET_RAW"
      "CAP_DAC_READ_SEARCH"
    ];
  };

  programs.zsh.enable = true;

  # Utilisateur
  users.users."pwn" = {
    isNormalUser = true;
    description = "pwn";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio"];
    initialPassword = "pwn";
  };

  home-manager.users.pwn = import ./home.nix;
}