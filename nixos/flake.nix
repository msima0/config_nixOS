{
  description = "NixOS msimao";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    niri.url = "github:sodiboo/niri-flake";

    home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };

  outputs = { self, nixpkgs, zen-browser, niri, noctalia, home-manager, devshell, ... }@inputs:

  let 
    sharedModules = [
      ./modules/system/configuration.nix 
      niri.nixosModules.niri

      home-manager.nixosModules.home-manager {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = ".bak";
            extraSpecialArgs = { inherit inputs; };
            sharedModules = [
              noctalia.homeModules.default
              ./modules/home/noctalia.nix
              ./modules/home/niri.nix
            ];
        };
      }

      ({ config, pkgs, ... }: {

        environment.systemPackages = [
          zen-browser.packages.${pkgs.system}.default
        ];
      })
    ];
    mkHost = name: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = sharedModules ++ [ ./hosts/${name}/${name}.nix ];
    };
  in {
    nixosConfigurations =  {
      msimao = mkHost "msimao";
      offsec = mkHost "offsec";
    };
  };
}