{ config, pkgs, ... }:

{
  # Réseau
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true;

  # Son (Pipewire)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.blueman.enable = true;

  # Batterie
  services.upower.enable = true;

  # Impression
  services.printing.enable = true;

  # Disques (puisque tu as demandé pour smartctl tout à l'heure)
  services.smartd = {
    enable = true;
    # notifications.mail.enable = true; # Décommente si tu as configuré un serveur mail
  };

  services.udisks2.enable = true;
  services.gvfs.enable = true;
}