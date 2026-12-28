{ inputs, pkgs, ... }:
{
	imports = [ inputs.zen-browser.homeModules.beta ];

	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";

    file.".gdbinit".text = ''
      source ${pkgs.gef}/share/gef/gef.py
    '';
	};

  programs = {
    zen-browser = {
      enable = true;

      policies = let
        mkExtensionSettings = builtins.mapAttrs (_: pluginId: {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/${pluginId}/latest.xpi";
          installation_mode = "force_installed";
        });
      in {
        ExtensionSettings = mkExtensionSettings {
          "uBlock0@raymondhill.net" = "ublock-origin";
          "wappalyzer@crunchlabz.com" = "wappalyzer";
          "foxyproxy@eric.h.jung" = "foxyproxy-standard";
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = "bitwarden-password-manager";
        };
      };
    };
    
    zsh = {
			shellAliases = {
				screen-home = "niri msg output Virtual-1 mode 1920x1080@60.000";
			};
		};
  };
}