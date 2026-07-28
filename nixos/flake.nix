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

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

  };

  outputs = { self, nixpkgs, zen-browser, niri, noctalia, home-manager, ... }@inputs: {

    # C'est ça qui permet de rebuild ton système !
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      
      # On passe tes inputs (comme zen-browser) à ton configuration.nix
      specialArgs = { inherit inputs zen-browser; }; 
      
      modules = [
        ./configuration.nix 
        ./noctalia.nix
        
        niri.nixosModules.niri

        home-manager.nixosModules.home-manager {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = ".bak";
              extraSpecialArgs = { inherit inputs; };
              sharedModules = [
                noctalia.homeModules.default
              ];
            users.msimao = import ./vm.nix;
          };
        }

        ({ config, pkgs, ... }: {

          environment.systemPackages = [
            zen-browser.packages.${pkgs.system}.default
          ];
        })
      ];
    };
  };
}
# sudo nixos-rebuild switch --flake .#nixos