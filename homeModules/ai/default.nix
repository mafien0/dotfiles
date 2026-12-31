# MADE BY CLANKER
{
  pkgs,
  lib,
  inputs,
  system,
  config,
  ...
}: let
  llmAgents = inputs.llm-agents.packages.${system};
in {
  imports = [
    ./antigravity.nix
  ];

  home = {
    sessionPath = ["${config.home.homeDirectory}/.local/bin"];

    packages = [
      llmAgents.opencode2
      pkgs.mcp-nixos

      pkgs.ripgrep
      pkgs.fd
      pkgs.python3
      pkgs.nushell
    ];

    file = {
      ".config/opencode/AGENTS.md".text =
        lib.concatMapStringsSep "\n\n" builtins.readFile [
          ./rules.md
          ./browse.md
          ./caveman.md
          ./judge.md
        ];

      ".config/opencode/opencode.json".text = builtins.toJSON {
        "$schema" = "https://opencode.ai/config.json";
        update = "disable";
        mcp = {
          servers = {
            browse = {
              type = "local";
              command = [
                "${config.home.homeDirectory}/.local/bin/browse"
                "mcp"
              ];
              environment = {
                OPENCODE_BROWSER_RUNTIME = "auto-update";
              };
            };
            nixos = {
              type = "local";
              command = [
                (lib.getExe pkgs.mcp-nixos)
              ];
            };
          };
        };
      };

      ".config/opencode/cli.json".text = builtins.toJSON {
        "$schema" = "https://opencode.ai/v2/cli.json";
        theme = {
          name = "system";
          mode = "system";
        };
        tabs = {
          mode = "off";
        };
      };
    };
  };

  systemd.user.services.opencode = {
    Unit = {
      Description = "OpenCode background server and web UI";
      After = ["network-online.target"];
    };
    Service = {
      ExecStartPre = "-${llmAgents.opencode2}/bin/opencode2 service stop";
      ExecStart = "${llmAgents.opencode2}/bin/opencode2 serve --service --hostname 0.0.0.0 --port 49374";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install.WantedBy = ["default.target"];
  };
}
