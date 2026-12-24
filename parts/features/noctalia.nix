{ inputs, ... }:

{
  flake.nixosModules.noctalia = { config, lib, ... }:
    let
      reglages = ../../hosts + "/${config.networking.hostName}/noctalia/default.nix";
    in
    {
      home-manager.sharedModules = [
        inputs.noctalia.homeModules.default
        {
          programs.zsh.shellAliases.port =
            "noctalia msg panel-toggle rxtsel/portctl:panel";
        }
      ] ++ lib.optional (builtins.pathExists reglages) reglages;
    };
}