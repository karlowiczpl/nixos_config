{ pkgs, ... }:

{
  imports = [
    ./nvim/nvim.nix
    ./alacritty.nix
    ./shell.nix
  ];

  home = {
    username = "karol";
    homeDirectory = "/home/karol";
    stateVersion = "25.11";
  };

  nixpkgs.config.allowUnFree = true;
}
