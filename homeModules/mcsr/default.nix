{
  pkgs,
  config,
  ...
}: let
  measuring-overlay = ../../assets/mcsr/measuring_overlay.png;
in {
  home.packages = [
    pkgs.waywall
    pkgs.ninjabrain-bot
  ];

  home.sessionVariables = {
    __GL_THREADED_OPTIMIZATIONS = "0"; # NVIDIA: fixes GLFW error 65544
  };

  xdg.configFile = {
    "waywall/nix.lua".text = ''
      return {
          ninjabrain_bot = "${pkgs.lib.getExe pkgs.ninjabrain-bot}",
          background = "${config.common.colors.base00}",
          measuring_overlay = "${measuring-overlay}",
      }
    '';

    "waywall/init.lua".source = ./init.lua;
  };
}
