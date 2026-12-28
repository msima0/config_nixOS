{
  flake.nixosModules.perso = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      python3
      virt-viewer
      docker
      kubectl
      kubernetes-helm
      minikube
      k9s
      iproute2
      tor-browser
      bitwarden-desktop
      thunderbird
      kdePackages.okular
      tesseract
    ];
  };
}