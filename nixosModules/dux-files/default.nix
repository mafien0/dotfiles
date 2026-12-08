{inputs, ...}: {
  # nixpkgs ships its own programs.dux-files module; dfiles 2.1.2 declares the same options.
  disabledModules = ["programs/dux-files.nix"];

  imports = [
    inputs.dfiles.nixosModules.dux-files
  ];

  programs.dux-files = {
    enable = true;

    portal = {
      enable = true;
      preferred = true;
      desktop = "hyprland";
    };
  };
}
