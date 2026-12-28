{ inputs, pkgs, ... }:
{
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";

    file.".gdbinit".text = ''
      source ${pkgs.gef}/share/gef/gef.py
    '';
	};

  programs = {    
    zsh = {
			shellAliases = {
				screen-home = "niri msg output Virtual-1 mode 1920x1080@60.000";
			};
		};
  };
}