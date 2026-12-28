{ inputs, pkgs, ... }:
{
	home = {
		username = "pwn";
		homeDirectory = "/home/pwn";
        stateVersion = "24.11";
	};

  programs = {    
    zsh = {
			shellAliases = {
				screen-home = "niri msg output Virtual-1 mode 1920x1080@60.000";
			};
		};
  };
}