{ pkgs, ... }:
{
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};

	programs = {
			home-manager.enable = true;

			zellij = {
					enable = true;
					enableBashIntegration = true;
					attachExistingSession = true;
					exitShellOnExit = true;
			};

			zsh = {
				enable = true;
			};
	};
}