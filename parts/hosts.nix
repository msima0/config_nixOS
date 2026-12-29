{ inputs, self, lib, ... }:

let
  hosts = {
    msimao = [ "niri" "noctalia" "zen" "perso" "bureau" "reverse"];
    offsec = [ "niri" "noctalia" "zen-pentest" "bureau" "pentest"];
    renix  = [ "niri" "noctalia" "zen-pentest" "bureau" "reverse"];
  };

  mkHost = name: features: inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules =
      [ self.nixosModules.base ]
      ++ map (feature: self.nixosModules.${feature}) features
      ++ [
        ../hosts/${name}/${name}.nix
        {
          networking.hostName = lib.mkDefault name;
          nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        }
      ];
  };
in
{
  flake.nixosConfigurations = lib.mapAttrs mkHost hosts;
}