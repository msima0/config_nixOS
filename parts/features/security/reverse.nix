# Reverse / pwn (renix)
{
  flake.nixosModules.reverse = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      ghidra
			radare2
			cutter
			gdb
      gcc
			gef
			file
			binutils
			ltrace
			strace
    ];

    home-manager.sharedModules = [
      {
        home.file.".gdbinit".text = ''
          source ${pkgs.gef}/share/gef/gef.py
        '';
      }
    ];
  };
}