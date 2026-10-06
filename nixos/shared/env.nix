{ config, pkgs, ... }:

{
  # --- VARIABLES D'ENVIRONNEMENT GLOBAL ---
  environment.sessionVariables = {
  };

  programs = {
    bash = {
      shellAliases = {
        # Reconstruire le système sans mettre à jour les dépôts
        nrb = "sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos";

        # rebuild vm
        nrb_vm = "cd ~/config_nixOS && nixos-rebuild build-vm --flake ~/config_nixOS/nixos#offsec";

        # run vm
        offsec = "~/config_nixOS/result/bin/run-offsec-vm";

        # Mettre à jour le flake.lock (télécharge les dernières versions)
        nup = "sudo nix flake update --flake ~/config_nixOS/nixos";

        # Update + Rebuild en une seule commande
        nupg = "sudo nix flake update --flake ~/config_nixOS/nixos && sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos";

        # Version rapide pour tester sans appliquer
        ntest = "sudo nixos-rebuild test --flake ~/config_nixOS/nixos#nixos";

        # Voir les différences (ce qui va être ajouté/supprimé)
        ndiff = "sudo nix profile diff-closures /nix/var/nix/profiles/system";

        # ouvrir code pour changer conf
        conf = "codium ~/config_nixOS";
      };
      # init zellij
      interactiveShellInit = ''
        if [ -z "$ZELLIJ" ]; then
          case "$TERM" in
              xterm-kitty)
                  exec zellij
                  ;;
          esac
      fi
    '';
    };
  };
}