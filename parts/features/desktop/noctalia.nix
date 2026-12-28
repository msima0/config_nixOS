{ inputs, ... }:

{
  flake.nixosModules.noctalia = { config, ... }:
    let
      toml = ../../../hosts + "/${config.networking.hostName}/noctalia/noctalia-config.toml";
    in
    {
      home-manager.sharedModules = [
        inputs.noctalia.homeModules.default
        {
          programs.noctalia = {
            enable = true;
            systemd.enable = true;
            settings = builtins.fromTOML (builtins.readFile toml);
          };
          programs.zsh.shellAliases.port =
            "noctalia msg panel-toggle rxtsel/portctl:panel";
        }
      ];
    };
}