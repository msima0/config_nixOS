{ config, pkgs, self, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    ./hardware.nix
  ];

  networking.hostName = "nixos";

  networking.hosts = {
    "192.168.50.2" = [ "lgtm.local grafana.lgtm.local ipfs.lgtm.local" ];
  };

  nixpkgs.config.allowUnfree = true;
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "msimao" ];
  
  virtualisation.docker.enable = true;

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio" "docker" "vboxusers"];
  };

  home-manager.users.msimao = import ./home.nix;
}