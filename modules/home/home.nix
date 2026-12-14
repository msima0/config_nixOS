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
				extended = false;
			};

			oh-my-zsh = {
				enable = true;
				plugins = [
					"git"
					"helm"
				];
				theme = "robbyrussell";
			};

			shellAliases = {
				# édition de la config
				conf = "codium ~/config_nixOS";

				nhs  = "nh os switch ~/config_nixOS";					# rebuild + switch
				nht  = "nh os test ~/config_nixOS";						# applique sans entrée de boot
				nhb  = "nh os boot ~/config_nixOS";						# applique au prochain boot
				nhu = "nh os switch --update ~/config_nixOS";	# update + rebuild
				ndiff = "nix profile diff-closures --profile /nix/var/nix/profiles/system";
				nhc  = "nh clean all --keep 20 --keep-since 7d";

				# port ouvert
				port = "noctalia msg panel-toggle rxtsel/portctl:panel";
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