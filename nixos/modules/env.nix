environment.shellAliases = {
  # Reconstruire le système sans mettre à jour les dépôts
  nrb = "sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos"; 
  # (Remplace ~/config_nixOS/nixos par le chemin vers ton dossier de flake, 
  # et nixos par le nom de ta configuration si elle porte un autre nom)

  # Mettre à jour le flake.lock (télécharge les dernières versions)
  nup = "nix flake update --flake ~/config_nixOS/nixos";

  # Le combo complet : Update + Rebuild en une seule commande
  nupg = "nix flake update --flake ~/config_nixOS/nixos && sudo nixos-rebuild switch --flake ~/config_nixOS/nixos#nixos";

  # Version rapide pour tester sans appliquer (utile pour voir s'il y a des erreurs)
  ntest = "sudo nixos-rebuild test --flake ~/config_nixOS/nixos#nixos";

  # Voir les différences (ce qui va être ajouté/supprimé) avant de lancer le rebuild
  ndiff = "nix profile diff-closures /nix/var/nix/profiles/system";
};