{ pkgs, ... }:
{
	programs.home-manager.enable = true;
	home = {
		username = "msimao";
		homeDirectory = "/home/msimao";
        stateVersion = "24.11";
	};

	programs.zellij.enable = true;
	programs.zellij.enableBashIntegration = true;
	programs.zellij.attachExistingSession = true;
}