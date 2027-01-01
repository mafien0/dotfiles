{
  lib,
  config,
  ...
}: {
  options.nixSettings.extraOptions = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = "nixos iso doesn't support that, so ill just disable it";
  };

  config = {
    nixpkgs.config = {
      allowBroken = false;
      allowUnfree = true;
    };
    nix.settings = {
      trusted-users = ["@wheel"];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = false;
      cores = 0;
      warn-dirty = false;
      extra-substituters = [
        "https://mafien0.cachix.org"
        "https://nix-community.cachix.org"
        "https://vic.cachix.org"
        "https://spicetify-nix.cachix.org"
        "https://helium-nix.cachix.org"
        "https://noctalia.cachix.org"
        "https://cache.numtide.com"
        "https://hyprland.cachix.org"
        "https://nix-cache.duxlabs.dev"
      ];
      extra-trusted-public-keys = [
        "mafien0.cachix.org-1:AwMLotTbNj8NxkUqXPA+kePW7bmFHOMNGqBAPbPsFYQ="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "vic.cachix.org-1:1fQNG1DxLTGd47MBAtr/IrUYIk+TTXDojOItpqFoxII="
        "spicetify-nix.cachix.org-1:jjnwULkvMdu0E5KGBbtgrISEfDdJTGSZ4ATkiFzZn5I="
        "helium-nix.cachix.org-1:a8YPjt9O4GPyX0u3gjg/aWpb14teU9aRiSG/MOaSFgw="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
      ];
    };
    nix.extraOptions = lib.mkIf config.nixSettings.extraOptions ''!include /home/mafien0/.config/nix/access-tokens.conf '';
  };
}
