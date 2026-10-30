{ pkgs, ... }:
{
	imports = [
		../shared/home.nix
	];

	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};
}