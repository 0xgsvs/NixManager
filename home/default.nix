{ ... }:
{
  imports = [
    ./nix.nix
    ./shell.nix
    ./dev.nix
    ./cli.nix
    ./containers.nix
  ];
  home = {
    username = "greed";
    homeDirectory = "/home/greed";
    stateVersion = "26.11";
  };
  programs.home-manager.enable = true;
}
