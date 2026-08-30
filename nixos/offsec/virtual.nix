{ config, pkgs, self, inputs, ... }:

{
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 8192;
      cores = 4;
      graphics = true;

      qemu.options = [
        "-vga none"
        "-device virtio-vga"
      ];
      diskImage = "/home/msimao/vms/offsec.qcow2";

      forwardPorts = [
        { from = "host"; host.port = 2222; guest.port = 22; }
      ];
    };
    services.openssh = {
      enable = true;
      settings.PasswordAuthentication = true;
    };
  };
}