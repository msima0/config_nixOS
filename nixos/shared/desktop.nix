{ config, pkgs, ... }:

{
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