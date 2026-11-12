{ pkgs, ... }:
{
	imports = [
		../../modules/home.nix/home.nix
	];

	home = {
		username = "pwn";
		homeDirectory = "/home/pwn";
        stateVersion = "24.11";
	};
}