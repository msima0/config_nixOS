{ config, pkgs, self, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./hardware.nix
    ./libvirt.nix
  ];

  networking = {
    hosts = {
      "192.168.50.2" = [ "lgtm.local grafana.lgtm.local ipfs.lgtm.local" ];
    };
  };

  nixpkgs.config.allowUnfree = true;
  virtualisation.virtualbox.host.enable = true;
  virtualisation.docker.enable = true;
  users.extraGroups.vboxusers.members = [ "msimao" ];

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio" "docker" "vboxusers" "libvirtd"];
  };

  # tmp
    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      zlib
      stdenv.cc.cc.lib
  ];

  services.smartd.enable = true;
  
  home-manager.users.msimao = import ./home.nix;
}