{ pkgs, config, inputs, ... }:

{
  # Paquets pour l'utilisateur
  users.users.pwn.packages = with pkgs; [
    # ── Bureau / système ──────────────────────────
    kdePackages.kate
    vscodium
    kitty
    zellij
    tmux
    fuzzel
    swaylock
    xwayland-satellite
    nautilus
    yazi
    udisks2
    libinput
    btop
    fastfetch
    smartmontools
    libreoffice
    gimp
    blanket
    localsend

    # ── Utilitaires CLI ───────────────────────────
    git
    curl
    wget
    httpie
    jq
    yq-go
    ripgrep
    fd
    fzf
    bat
    tree
    hexyl
    xxd
    file
    binutils          # strings, objdump...
    unzip
    p7zip
    rlwrap

    # ── Langages / dev ────────────────────────────
    (python3.withPackages (ps: with ps; [
      requests
      httpx
      beautifulsoup4
      lxml
      pycryptodome
      pyjwt
      flask
      paramiko
      scapy
      selenium
      pyyaml
      pwntools
    ]))
    go
    nodejs
    php
    ruby
    gcc
    gnumake

    # ── Reconnaissance / énumération ──────────────
    nmap
    rustscan
    masscan
    subfinder
    amass
    assetfinder
    dnsx
    httpx
    katana
    hakrawler
    gau
    waybackurls
    gowitness
    whatweb
    wafw00f
    dnsutils
    whois

    # ── Fuzzing / brute force web ─────────────────
    ffuf
    feroxbuster
    gobuster
    wfuzz
    dirb
    arjun

    # ── Scanners de vulnérabilités ────────────────
    nuclei
    nikto
    wpscan
    zap
    testssl
    sslscan

    # ── Exploitation web ──────────────────────────
    burpsuite         # unfree
    caido
    sqlmap
    nosqli
    dalfox            # XSS
    commix            # command injection
    jwt-hack
    interactsh        # OOB / blind SSRF, XXE, XSS

    # ── API / JS / secrets ────────────────────────
    bruno
    postman           # unfree
    trufflehog
    gitleaks
    gf

    # ── Proxy / réseau / interception ─────────────
    mitmproxy
    wireshark
    tcpdump
    netcat-openbsd
    socat
    proxychains-ng
    openssl
    openvpn
    cloudflared
    ngrok             # unfree

    # ── Tunnelling / pivoting ─────────────────────
    chisel
    ligolo-ng
    sshpass

    # ── Cracking de mots de passe ─────────────────
    hashcat
    john
    hydra
    medusa
    ncrack
    crunch
    cewl
    hashid

    # ── Crypto / encodage ─────────────────────────
    cyberchef

    # ── Exploitation / post-exploitation / AD ─────
    metasploit
    exploitdb         # searchsploit
    netexec
    impacket-rs
    evil-winrm
    responder
    bloodhound-ce
    smbmap
    enum4linux-ng
    ldapdomaindump
    pwncat
    kerbrute

    # ── Reverse / pwn ─────────────────────────────
    # ghidra
    # radare2
    # cutter
    # gdb
    # ltrace
    # strace

    # ── Forensics / stéganographie ────────────────
    binwalk
    foremost
    exiftool
    steghide
    stegseek
    zsteg

    # ── Notes / capture / presse-papier ───────────
    cherrytree
    obsidian          # unfree
    grim
    slurp
    wl-clipboard

    # ── privacy ───────────────────────────────────
    tor
    torsocks
    nyx
  ];

  # Paquets pour tout le système
  environment.systemPackages = with pkgs; [
    seclists
    rockyou
    # wget
  ];

  # Autoriser les paquets non libres (ex: NVIDIA, Discord, etc.)
  nixpkgs.config.allowUnfree = true;

  # Firefox (généralement system-wide)
  programs.firefox.enable = true;
}