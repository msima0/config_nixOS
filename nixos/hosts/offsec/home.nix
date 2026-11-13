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

	programs = {
		noctalia = {
			enable = true;
    	settings = builtins.fromTOML (builtins.readFile ../../modules/home/noctalia/noctalia-config.toml);
		};
	};
}