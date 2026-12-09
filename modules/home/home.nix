{ pkgs, ... }:
{

	xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

	programs = {
		home-manager.enable = true;
		git = {
			enable = true;
			settings = {
				user.name = "msima0";
				user.email = "128370316+msima0@users.noreply.github.com";
				init.defaultBranch = "main";
			};
		};

		zellij = {
				enable = true;
				enableBashIntegration = true;
				attachExistingSession = true;
				exitShellOnExit = true;
		};

		zsh = {
			enable = true;
			autosuggestion.enable = true;
			autosuggestion.strategy = [
				"history"
				"completion"
				"match_prev_cmd"
			];

			history = {
				size = 10000;
				save = 10000;
				path = "$HOME/.zsh_history";
				ignoreAllDups = true;
				extended = false;    # garde un format simple
			};

			oh-my-zsh = {
				enable = true;
				plugins = [
					"git"
					"helm"
				];
				theme = "robbyrussell";
			};
		};

		noctalia = {
			enable = true;
			systemd.enable = true;
			settings = builtins.fromTOML (builtins.readFile ./noctalia/noctalia-config.toml);
		};

		kitty = {
			enable = true;
			extraConfig = builtins.readFile ./kitty/kitty.conf;
		};
	};
}