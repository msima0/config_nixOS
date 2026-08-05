{ pkgs, ... }:

let
  # On crée un wrapper qui force VirtualBox à utiliser le backend Wayland de Qt
  virtualbox-wrapped = pkgs.runCommand "virtualbox-wayland-wrapper" {} ''
    mkdir -p $out/bin
    cat > $out/bin/virtualbox << EOF
    #!/run/current-system/sw/bin/bash
    # On force Qt à ne pas chercher X11
    export QT_QPA_PLATFORM=wayland
    # On lance le vrai VirtualBox
    exec ${pkgs.virtualbox}/bin/virtualbox "\$@"
    EOF
    chmod +x $out/bin/virtualbox
  '';
in
{
  # On ajoute notre wrapper AVANT le vrai virtualbox dans le PATH
  environment.systemPackages = [ virtualbox-wrapped ];
}