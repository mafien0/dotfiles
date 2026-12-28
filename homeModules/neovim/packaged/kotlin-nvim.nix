# MADE BY CLANKER
{pkgs}:
pkgs.vimUtils.buildVimPlugin {
  pname = "kotlin-nvim";
  version = "2.7.0";
  src = pkgs.fetchFromGitHub {
    owner = "AlexandrosAlexiou";
    repo = "kotlin.nvim";
    rev = "v2.7.0";
    sha256 = "sha256-yBtLrYRaFNibgSztt9OXP3ngneg3DiNslqIvgTPysm0=";
  };
}
