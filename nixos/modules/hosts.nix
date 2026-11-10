{ inputs, ... }:
let
  sharedModules = [
    ./../shared/configuration.nix
    inputs.niri.nixosModules.niri

    inputs.home-manager.nixosModules.home-manager
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = ".bak";
        extraSpecialArgs = { inherit inputs; };
        sharedModules = [
          inputs.noctalia.homeModules.default
          ./../shared/noctalia.nix
          ./../shared/niri.nix
        ];
      };
    }
  ];
in
{
  flake.nixosConfigurations = {
    nixos = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = sharedModules ++ [ ./../msimao/msimao.nix ];
    };
    offsec = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = sharedModules ++ [ ./../offsec/offsec.nix ];
    };
  };
}