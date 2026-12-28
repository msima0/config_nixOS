{ inputs, ... }:

{
  flake.nixosModules.niri = { lib, pkgs, ... }: {
    imports = [ inputs.niri.nixosModules.niri ];

    programs.niri.enable = true;
    programs.niri.package = pkgs.niri;

    xdg.portal.config.niri = lib.mkForce {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.Settings" = "gtk";
      "org.freedesktop.impl.portal.FileChooser" = "gtk";
      "org.freedesktop.impl.portal.ScreenCast" = "gnome";
      "org.freedesktop.impl.portal.Screenshot" = "gnome";
    };

    home-manager.sharedModules = [
      {
        xdg.configFile."niri/config.kdl".source =
          ../../../modules/home/niri/config.kdl;
      }
    ];
  };
}