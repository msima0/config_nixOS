{ config, pkgs, inputs, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    ./virtual.nix
  ];

  nixpkgs.config.allowUnfree = true;
  networking.hostName = "offsec";

  fonts.packages = with pkgs; [
    dejavu_fonts
    noto-fonts
  ];

  # Utilisateur
  users.users."pwn" = {
    isNormalUser = true;
    description = "pwn";
    extraGroups = [ "networkmanager" "wheel" "bluetooth" "audio"];
    initialPassword = "pwn";
  };

  home-manager.users.pwn = import ./home.nix;
}