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
				# édition de la config
				conf = "codium ~/config_nixOS";

				# système (hôte msimao), NH_FLAKE est déjà défini par programs.nh.flake
				nhs  = "nh os switch";              # rebuild + switch
				nht  = "nh os test";                # applique sans entrée de boot
				nhb  = "nh os boot";                # applique au prochain boot
				nhu = "nh os switch --update";     # update + rebuild
				ndiff = "nix profile diff-closures --profile /nix/var/nix/profiles/system";
				nhc  = "nh clean all --keep 20 --keep-since 7d";

				# VM offsec
				nhvm = "nh os build-vm -H offsec -o ~/config_nixOS/result";
				offsec = "virt-manager --connect qemu:///system --show-domain-console nixoff";
				offsec-reset = "rm -f $HOME/vms/offsec.qcow2";

				# port ouvert
				port = "noctalia msg panel-toggle rxtsel/portctl:panel";
			};
		};
		nh.flake = "/home/msimao/config_nixOS";
	};
}