{ pkgs, inputs, ... }:
{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = builtins.fromTOML (builtins.readFile ../../modules/home/noctalia/noctalia-config.toml);
  };
}