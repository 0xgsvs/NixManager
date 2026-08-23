{ pkgs, ... }:
{
  programs = {
    mise = {
      enable = true;
      enableFishIntegration = true;
    };

    jujutsu.enable = true;

    jjui.enable = true;
    mergiraf.enable = true;
  };

  home.packages = with pkgs; [
    lazydocker
    lazygit

    # LSPs & Formatters
    typescript-language-server
    vscode-json-languageserver
    taplo
    oxfmt
    oxlint
    lua-language-server
    stylua
    usage

    # jjui
    jj-vine
    difftastic
  ];
}
