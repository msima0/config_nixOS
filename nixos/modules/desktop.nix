{ config, pkgs, ... }:

{
  # Activer le serveur graphique X/Wayland
  services.xserver.enable = true;

  # Gestionnaire de connexion
  services.displayManager.sddm.enable = true;
  services.displayManager.defaultSession = "niri";

  # Niri
  programs.niri.enable = true;
  programs.niri.package = pkgs.niri;

  # Clavier (Layout X11 pour le TTY / SDDM)
  services.xserver.xkb = {
    layout = "fr,us"; 
    variant = "";
    options = "grp:win_space_toggle";
  };
}