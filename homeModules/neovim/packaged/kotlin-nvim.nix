# MADE BY CLANKER
{ pkgs }:
pkgs.vimUtils.buildVimPlugin {
  pname = "kotlin-nvim";
  version = "2.6.0";
  src = pkgs.fetchFromGitHub {
    owner = "AlexandrosAlexiou";
    repo = "kotlin.nvim";
    rev = "v2.6.0";
    sha256 = "sha256-0iLGPHO6Jrw+cNsycZmKhB5cRnUbSWZP9Q7Lu6tiu7w=";
  };
}