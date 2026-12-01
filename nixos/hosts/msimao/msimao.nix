{ config, pkgs, self, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    ./hardware.nix
  ];

  networking = {
    hostName = "nixos";

    hosts = {
      "192.168.50.2" = [ "lgtm.local grafana.lgtm.local ipfs.lgtm.local" ];
    };
  };


  nixpkgs.config.allowUnfree = true;
  # virtualisation.virtualbox.host.enable = true;
  virtualisation.docker.enable = true;
  users.extraGroups.vboxusers.members = [ "msimao" ];

  programs = {
    zsh.enable = true;
    nh = {
      enable = true;
      clean.enable = true;
      flake = "/home/msimao/config_nixOS/nixos/";
    };
  };

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio" "docker" "vboxusers"];
  };

  home-manager.users.msimao = import ./home.nix;
}