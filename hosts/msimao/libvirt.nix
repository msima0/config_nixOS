# modules/system/virtualisation.nix
{ pkgs, ... }:
{
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      swtpm.enable = true;
      vhostUserPackages = [ pkgs.virtiofsd ];
    };
  };
  virtualisation.spiceUSBRedirection.enable = true;

  users.users.msimao.extraGroups = [ "libvirtd" ];
  environment.sessionVariables.LIBVIRT_DEFAULT_URI = "qemu:///system";
}