{ inputs, pkgs, ... }:
{
	imports = [ inputs.zen-browser.homeModules.beta ];

	home = {
		username = "pwn";
		homeDirectory = "/home/pwn";
        stateVersion = "24.11";
	};

  programs.zen-browser = {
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
      };
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "msima0";
      user.email = "128370316+msima0@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };
}