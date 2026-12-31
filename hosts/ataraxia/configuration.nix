{
  pkgs,
  inputs,
  system,
  flakePath,
  ...
}: let
  nixosModules = [
    "avahi"
    "nix"
    "ddc"
    "docker"
    "gvfs"
    "localsend"
    "nh"
    "hyprland"
    "nix-index"
    "nix-ld"
    "nvidia"
    "obs-studio"
    "pipewire"
    "ssh"
    "ssh-login-notify"
    "steam"
    "tailscale"
    "dux-files"
  ];
in {
  imports =
    [
      ./hardware.nix
      ./disko.nix
      inputs.home-manager.nixosModules.home-manager
    ]
    ++ (map (m: ../../nixosModules/${m}) nixosModules);

  networking = {
    hostName = "ataraxia";
    networkmanager.enable = true;
    firewall.allowedTCPPorts = [8000];
    firewall.interfaces.tailscale0.allowedTCPPorts = [49374];
  };

  # Home-manager
  home-manager = {
    backupFileExtension = "bak";
    useGlobalPkgs = true;
    users.mafien0.imports = [./home.nix];
    extraSpecialArgs = {
      inherit inputs system flakePath;
    };
  };

  # Nix(OS)
  system.stateVersion = "26.11";
  # Remove once nixpkgs fixes fastmcp 3.4.7 snapshot failure with mcp_1 1.30.0
  nixpkgs.overlays = [
    (_final: prev: {
      pythonPackagesExtensions =
        prev.pythonPackagesExtensions
        ++ [
          (_pyFinal: pyPrev: {
            fastmcp = pyPrev.fastmcp.overridePythonAttrs {
              doCheck = false;
            };
          })
        ];
    })
  ];

  # Me specific
  time.timeZone = "Asia/Almaty";
  services.xserver.xkb.layout = "us";
  i18n.defaultLocale = "en_US.UTF-8";

  # Preserve token
  security.sudo.extraConfig = ''
    Defaults env_keep += "GITHUB_TOKEN"
  '';

  # Grub
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
    };
    efi.canTouchEfiVariables = true;
  };

  # Users
  users.users.mafien0 = {
    isNormalUser = true;
    linger = true;
    initialPassword = "passwd";
    extraGroups = [
      "input"
      "wheel"
      "disk"
    ];
    shell = pkgs.zsh;
  };

  # Varios
  services = {
    journald.settings.Journal.SystemMaxUse = "500M";
  };
  programs = {
    dconf.enable = true;
    zsh.enable = true;
  };
}
