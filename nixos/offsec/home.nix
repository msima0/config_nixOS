{ pkgs, ... }:
{
	programs.home-manager.enable = true;
	home = {
		username = "pwn";
		homeDirectory = "/home/pwn";
        stateVersion = "24.11";
	};
}