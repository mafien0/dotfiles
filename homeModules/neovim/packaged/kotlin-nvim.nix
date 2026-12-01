# MADE BY CLANKER
{ pkgs }:
pkgs.vimUtils.buildVimPlugin {
  pname = "kotlin-nvim";
  version = "2.5.0";
  src = pkgs.fetchFromGitHub {
    owner = "AlexandrosAlexiou";
    repo = "kotlin.nvim";
    rev = "v2.5.0";
    sha256 = "sha256-raEIjlUDJKMFw31DVvsv7FJJ+2GUke5qV8IPAga9EcM=";
  };
}