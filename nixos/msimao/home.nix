{ pkgs, ... }:
{
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};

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

			oh-my-zsh = {
				enable = true;
				plugins = [
					"git"
				];
				theme = "robbyrussell";
			};
		};
	};
}