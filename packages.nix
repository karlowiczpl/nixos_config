{ config, pkgs, ...}:
let
  cli = with pkgs; [
    unzip
  ];
  network = with pkgs; [
    nmap
    arp-scan
    google-chrome
  ];
  gui = with pkgs; [
    nautilus
  ];
  virt = with pkgs; [
    gnome-boxes
  ];
  dev = with pkgs; [
    gcc
    git
  ];
  sys = with pkgs; [
    home-manager
  ];
  nvim = with pkgs; [
    tree-sitter
    ripgrep
    _0xproto
    grc
  ];
in

{
  environment.systemPackages = 
    cli
    ++ network
    ++ gui
    ++ virt
    ++ dev
    ++ sys
    ++ nvim;
}
