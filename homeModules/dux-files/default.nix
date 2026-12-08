{
  config,
  inputs,
  ...
}: {
  imports = [
    inputs.dfiles.homeModules.dux-files
  ];

  programs.dux-files = {
    enable = true;

    systemd.enable = false;
    portal.enable = false;

    settings = {
      themeMode = config.programs.dank-material-shell.settings.theme;
      colorSource = "custom";
      customThemeFile = config.programs.dank-material-shell.settings.customThemeFile;
    };
  };
}
