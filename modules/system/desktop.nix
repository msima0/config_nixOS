{ config, pkgs, ... }:

{
  # Clavier (Layout X11 pour le TTY / SDDM)
  services.xserver.xkb = {
    layout = "fr,us"; 
    variant = "";
    options = "grp:win_space_toggle";
  };
}