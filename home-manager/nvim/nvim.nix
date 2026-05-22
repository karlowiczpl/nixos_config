{ pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    plugins.lz-n.enable = true;
    globals.mapleader = " ";

    imports = [
      ./plugins/treesitter.nix
      ./plugins/bufferline.nix
      ./plugins/lsp.nix
      ./plugins/indent-blankline.nix
      ./plugins/auto-comment.nix
      ./plugins/auto-pairs.nix
      ./plugins/gitsigns.nix
      ./plugins/colorizer.nix

      ./keymaps.nix
      ./colorscheme.nix
    ];
  };
}
