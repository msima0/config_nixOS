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
				# start isolate
				isolate ="virsh net-start isolated";
				# VM offsec
				offsec = "virt-manager --connect qemu:///system --show-domain-console nixoff";
				# VM renix
				renix = "virt-manager --connect qemu:///system --show-domain-console renix";
			};
		};
	};
}