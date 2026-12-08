{ config, pkgs, self, inputs, ... }:

{
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 10 * 1024;
      cores = 8;
      graphics = true;

      diskSize = 40 * 1024;
      useNixStoreImage = true;
      writableStoreUseTmpfs = false;
      writableStore = true;

      qemu.options = [
        "-vga none"
        "-device virtio-vga-gl"
        "-display gtk,gl=on,grab-on-hover=on"
      ];
      diskImage = "/home/msimao/vms/offsec.qcow2";

      forwardPorts = [
        { from = "host"; host.address = "127.0.0.1"; host.port = 2222; guest.port = 22; }
      ];
    };

    services.openssh = {
      enable = true;
      settings.PasswordAuthentication = true;
    };
  };
}