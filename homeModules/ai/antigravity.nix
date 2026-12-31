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
  home = {
    sessionVariables = {
      AGY_CLI_DISABLE_AUTO_UPDATE = "true";
    };

    packages = [
      llmAgents.antigravity-cli
      pkgs.nodejs
    ];

    file = {
      ".gemini/config/AGENTS.md".text =
        lib.concatMapStringsSep "\n\n" builtins.readFile [
          ./rules.md
          ./browse.md
          ./caveman.md
          ./judge.md
        ];

      ".gemini/config/mcp_config.json".text = builtins.toJSON {
        mcpServers = {
          browse = {
            command = "${config.home.homeDirectory}/.local/bin/browse";
            args = ["mcp"];
            env = {
              OPENCODE_BROWSER_RUNTIME = "auto-update";
            };
          };
          nixos = {
            command = lib.getExe pkgs.mcp-nixos;
          };
        };
      };

      ".gemini/antigravity-cli/settings.json".text = builtins.toJSON {
        "$schema" = "https://antigravity.google/schemas/v1/settings.json";
        colorScheme = "terminal";
      };
    };
  };
}
