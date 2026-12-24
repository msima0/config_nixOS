{ inputs, ... }:

{
  flake.nixosModules.base = {
    imports = [
      ../../modules/system/configuration.nix
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
      extraSpecialArgs = { inherit inputs; };
      sharedModules = [ ../../modules/home/home.nix ];
    };
  };
}