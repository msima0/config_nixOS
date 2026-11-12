{ pkgs, ... }:
{
	programs = {
		home-manager.enable = true;
		git.enable = true;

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

			history.size = 1000;
			history.ignoreAllDups = true;
			history.path = "$HOME/.zsh_history";

			oh-my-zsh = {
				enable = true;
				plugins = [
					"git"
					"helm"
				];
				theme = "robbyrussell";
			};
		};
	};
}