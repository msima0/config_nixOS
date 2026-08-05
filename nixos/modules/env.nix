{ config, pkgs, ... }:

{
  # --- VARIABLES D'ENVIRONNEMENT GLOBAL ---
  environment.sessionVariables = {
    WAYLAND_DISPLAY = "wayland-1";
    XDG_SESSION_TYPE = "wayland";
    QT_QPA_PLATFORM = "wayland"; 
  };

  programs = {
    bash = {
      shellAliases = {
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
      };
    };
  };
}