# MADE BY CLANKER
{pkgs, ...}: {
  home.packages = with pkgs; [
    # -- Basic --
    zip
    unzip
    wget
    killall
    ncdu
    cloc

    # gnupg + pinentry-gnome3: see programs.gpg / services.gpg-agent below
    kdePackages.kleopatra

    gcc
    ffmpeg
    fzf
    lazydocker
    ntfs3g
    python3
    ripgrep

    # -- Gui --
    bruno
    pixelorama

    # vscodium

    # -- Games --
    mangohud
    (olympus.override {celesteWrapper = "steam-run";})
    ckan

    # -- Fonts --
    # Nerd Fonts
    nerd-fonts.fira-code
    nerd-fonts.hack
    nerd-fonts.jetbrains-mono
    nerd-fonts.noto
    nerd-fonts.sauce-code-pro

    # General purpose
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    dejavu_fonts
    ubuntu-classic

    # Metric-compatible MS fonts
    liberation_ttf
    carlito
    caladea

    # Adobe Source fonts
    source-code-pro
    source-sans-pro
    source-serif-pro
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [
        "JetBrainsMono Nerd Font"
        "FiraCode Nerd Font"
        "Hack Nerd Font"
        "Source Code Pro"
        "DejaVu Sans Mono"
        "Noto Sans Mono"
      ];
      sansSerif = [
        "Noto Sans"
        "Ubuntu"
        "DejaVu Sans"
        "Source Sans Pro"
      ];
      serif = [
        "Noto Serif"
        "Source Serif Pro"
        "DejaVu Serif"
      ];
      emoji = [
        "Noto Color Emoji"
      ];
    };
  };

  programs.gpg = {
    enable = true;
    package = pkgs.gnupg;
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-gnome3;
  };
}
