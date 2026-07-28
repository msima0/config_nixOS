{ pkgs, inputs, ... }:
{
  home-manager.users.msimao = {

    programs.noctalia = {
      enable = true;
      settings = {
        # configure options
      };
    };
  };
}