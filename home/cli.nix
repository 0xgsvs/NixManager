{ pkgs, ... }:
{
  programs = {
    zellij.enable = true;
    jq.enable = true;
    ripgrep.enable = true;
    bat.enable = true;
  };

  # CLI tools
  home.packages = with pkgs; [
    dust
    tree-sitter
    xh
    lazysql
    usql
    radare2
    ninja
  ];
}
