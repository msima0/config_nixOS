{ config, pkgs, self, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    ./hardware.nix
  ];

  networking.hostName = "nixos";

  # networking.hosts = {
  #   "127.0.0.2" = [ "lgtm.local grafana.lgtm.local ipfs.lgtm.local" ];
  # };

  virtualisation.docker.enable = true;

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio" "docker"];
  };

  home-manager.users.msimao = import ./home.nix;
}