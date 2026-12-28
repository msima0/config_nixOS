{
  flake.nixosModules.bureau = { pkgs, ... }: {
    nixpkgs.config.allowUnfree = true;
    programs.firefox.enable = true;

    environment.systemPackages = with pkgs; [
      kdePackages.kate
      vscodium
      libreoffice
      gimp
      blanket
      localsend
      git
      gnumake
      nodejs
      jq
      tree
      unzip
      nmap
      btop
      fastfetch
      smartmontools
      udisks2
      yazi
      nautilus
      xwayland-satellite
      grim
      slurp
    ];
  };
}