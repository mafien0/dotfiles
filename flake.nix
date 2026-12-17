{
  outputs = inputs: let
    system = "x86_64-linux";
    flakePath = "/home/mafien0/nix";

    pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };

    specialArgs = {
      inherit inputs system flakePath;
    };

    packages.${system} = {
      nixcheck = import ./pkgs/nixcheck.nix {inherit pkgs;};
      nixformat = import ./pkgs/nixformat.nix {inherit pkgs;};
      kotlin-lsp = import ./pkgs/kotlin-lsp {inherit pkgs;};
    };
  in {
    inherit packages;
    nixosConfigurations = {
      ataraxia = inputs.nixpkgs.lib.nixosSystem {
        inherit system specialArgs;
        modules = [
          ./hosts/ataraxia/configuration.nix
        ];
      };
      iso = inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hosts/iso/configuration.nix
        ];
      };
    };

    formatter.${system} = import pkgs/nixformat.nix {inherit pkgs;};

    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        just
      ];
    };
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # shared by: llm-agents, stylix
    systems = {
      url = "github:nix-systems/default";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/master";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        systems.follows = "systems";
      };
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "flake-compat";
        flake-utils.follows = "flake-utils";
      };
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Pinning it because stylix's nixcord target does not support the new options yet
    nixcord = {
      url = "github:4evy/nixcord/30e741a8dd6d9ea918a99f66389b17612e134145";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        nixpkgs-ci.follows = "nixpkgs";
        nixpkgs-packages.follows = "nixpkgs";
        home-manager.follows = "home-manager";
        treefmt-nix.follows = "treefmt-nix";
      };
    };

    flint = {
      url = "github:NotAShelf/flint";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # shared by: dms, dfiles
    dank-qml-common = {
      url = "github:duxlabs-dev/dux-qml-common/2eb518fa47397d9b06d5ab1fd49bf045e16018e0";
      flake = false;
    };

    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        dank-qml-common.follows = "dank-qml-common";
      };
    };

    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dfiles = {
      url = "github:duxlabs-dev/dux-files/v2.1.2";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        dank-qml-common.follows = "dank-qml-common";
      };
    };

    # Damn what a cool package i wonder who made it
    mfetch = {
      url = "git+https://codeberg.org/mafien0/mfetch";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
      };
    };

    nix-alien = {
      url = "github:thiagokokada/nix-alien";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "flake-compat";
        nix-index-database.follows = "nix-index-database";
      };
    };

    # Pinning it, because i dont want to update it that often
    llm-agents = {
      url = "github:numtide/llm-agents.nix/499fb79f92064e92cdb968d12ffeb92d36243b50";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        systems.follows = "systems";
        treefmt-nix.follows = "treefmt-nix";
        flake-parts.follows = "flake-parts";
      };
    };

    # shared by: helium, nix-alien
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };

    # shared by: nixcord
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };

    # shared by: stylix
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
  };
}
