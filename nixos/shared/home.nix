{ pkgs, ... }:
{
	programs = {
		home-manager.enable = true;
		git.enable = true;

		zellij = {
				enable = true;
				enableBashIntegration = true;
				attachExistingSession = true;
				exitShellOnExit = true;
		};

		zsh = {
			enable = true;

			shellAliases = {
        # ouvrir code pour changer conf
        conf = "codium ~/config_nixOS";

				# Reconstruire le système sans mettre à jour les dépôts
        nrb = "sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos";
				
        # Mettre à jour le flake.lock (télécharge les dernières versions)
        nup = "sudo nix flake update --flake ~/config_nixOS/nixos";

        # Update + Rebuild en une seule commande
        nupg = "sudo nix flake update --flake ~/config_nixOS/nixos && sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos";

        # Version rapide pour tester sans appliquer
        ntest = "sudo nixos-rebuild test --flake ~/config_nixOS/nixos#nixos";

        # Voir les différences (ce qui va être ajouté/supprimé)
        ndiff = "sudo nix profile diff-closures /nix/var/nix/profiles/system";

        # rebuild vm
        nrb_vm = "cd ~/config_nixOS && nixos-rebuild build-vm --flake ~/config_nixOS/nixos#offsec";

        # run vm
        offsec = "~/config_nixOS/result/bin/run-offsec-vm";
			};

			oh-my-zsh = {
				enable = true;
				plugins = [
					"git"
				];
				theme = "robbyrussell";
			};
		};
	};
}