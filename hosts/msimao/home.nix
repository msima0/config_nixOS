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
				# start qemu
				qemu-start = "virsh -c qemu:///system net-start default";
				# VM offsec
				offsec = "virsh -c qemu:///system net-start default && virt-manager --connect qemu:///system --show-domain-console nixoff";
			};
		};

		noctalia = {
			enable = true;
			systemd.enable = true;
			settings = builtins.fromTOML (builtins.readFile ./noctalia/noctalia-config.toml);
		};
	};
}