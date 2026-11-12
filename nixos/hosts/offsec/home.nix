{ pkgs, ... }:
{
	imports = [
		../../modules/home/home.nix
	];

	home = {
		username = "pwn";
		homeDirectory = "/home/pwn";
        stateVersion = "24.11";
	};
}