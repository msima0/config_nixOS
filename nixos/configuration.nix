{ config, pkgs, self, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./modules/hardware.nix
    ./modules/desktop.nix
    ./modules/services.nix
    ./modules/packages.nix
    ./modules/env.nix
  ];

  # --- REGLAGES SYSTEME DE BASE ---
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "nixos";
  time.timeZone = "Europe/Paris";

  # Langues
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" ];
    # Les packages sont désormais gérés dans modules/packages.nix !
  };

  # Version du système (Ne pas changer)
  system.stateVersion = "26.05"; 
}