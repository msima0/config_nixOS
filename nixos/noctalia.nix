{ pkgs, inputs, ... }:
{
  home-manager.users.msimao = {

    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = {
        # configure options
      };
    };
  };
}