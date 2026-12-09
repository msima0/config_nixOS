{ config, pkgs, inputs, modulesPath, ... }:

{
  # --- IMPORTS DES MODULES ---
  imports = [
    ./packages.nix
    #./virtual.nix
    ./environment.nix
    (modulesPath + "/profiles/qemu-guest.nix")
    ./hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfree = true;

  # --- Boot (VM UEFI) ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # --- Invité QEMU/SPICE ---
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  fonts.packages = with pkgs; [ dejavu_fonts noto-fonts ];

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
  programs.wireshark.enable = true;

  # Utilisateur
  users.users."pwn" = {
    isNormalUser = true;
    description = "pwn";
    extraGroups = [ "networkmanager" "wheel" "wireshark" "audio"];
    initialPassword = "pwn";
  };

  home-manager.users.pwn = import ./home.nix;
}