{ config, pkgs, ... }:

{
  # --- VARIABLES D'ENVIRONNEMENT GLOBAL ---
  environment.sessionVariables = {
  };

  programs = {
    bash = {
      # init zellij
      interactiveShellInit = ''
        if [ -z "$ZELLIJ" ]; then
            case "$TERM" in
                xterm-kitty)
                    exec zellij
                    ;;
            esac
        fi
        if [ -z "$__HM_ZSH_SESS_VARS_SOURCED" ]; then
            case "$TERM" in
                xterm-kitty)
                    zsh
                    ;;
            esac
        fi
      '';
    };
  };
}