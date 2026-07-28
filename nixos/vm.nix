{ pkgs, ... }:
{
	programs.home-manager.enable = true;
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};
}