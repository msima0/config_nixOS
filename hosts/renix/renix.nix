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
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";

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

  programs.wireshark.enable = true;

  # Utilisateur
  users.users."msimao" = {
    isNormalUser = true;
    description = "msimao";
    extraGroups = [ "networkmanager" "wheel" "wireshark" "audio"];
    initialPassword = "msimao";
  };

  home-manager.users.msimao = import ./home.nix;
}
