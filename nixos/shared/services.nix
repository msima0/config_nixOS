{ config, pkgs, ... }:

{
  # Réseau
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true;
  security.rtkit.enable = true;

  services = {

    # Activer le serveur graphique X/Wayland
    xserver.enable = true;

    # Gestionnaire de connexion
    displayManager.sddm.enable = true;
    displayManager.defaultSession = "niri";

    # Son (Pipewire)
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    blueman.enable = true;

    # Batterie
    upower.enable = true;

    # Impression
    printing.enable = false;

    # Disques
    smartd = {
      enable = true;
      # notifications.mail.enable = true;
    };

    udisks2.enable = true;
    gvfs.enable = true;
  };
}