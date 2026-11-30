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
  

  security.pam.loginLimits = [
    { domain = "msimao"; type = "hard"; item = "nofile"; value = 1000000; }
    { domain = "msimao"; type = "soft"; item = "nofile"; value = 1000000; }
  ];

  programs.zsh.enable = true;

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio" "docker" "vboxusers"];
  };

  home-manager.users.msimao = import ./home.nix;
}