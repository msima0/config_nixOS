{ pkgs, ... }:

{
  environment.pathsToLink = [ "/share/wordlists" ];

  systemd.tmpfiles.rules = [
    "d /usr/share 0755 root root -"
    "L+ /usr/share/wordlists - - - - /run/current-system/sw/share/wordlists"
  ];

  environment.variables = {
    WORDLISTS = "/usr/share/wordlists";
    SECLISTS  = "/usr/share/wordlists/seclists";
  };
}