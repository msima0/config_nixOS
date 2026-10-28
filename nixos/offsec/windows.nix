{ pkgs, config, inputs, ... }:

{
  users.users.pwn.packages = with pkgs; [

    # windows
    # bloodhound
    bloodhound-py
    bloodhound-ce
    netexec
    evil-winrm
    certipy
    rusthound-ce
    mimikatz
    powerview
    python314Packages.impacket
    responder
    kerbrute
  ];
}