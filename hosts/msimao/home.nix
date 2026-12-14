{ pkgs, ... }:
{
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};

	programs = {
		zsh = {
			shellAliases = {
				# VM offsec
				offsec = "virt-manager --connect qemu:///system --show-domain-console nixoff";
			};
		};
	};
}