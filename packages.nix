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
    alacritty
    spotify
  ];
  virt = with pkgs; [
    gnome-boxes
  ];
  dev = with pkgs; [
    gcc
    git
  ];
  sys = with pkgs; [
    grc
    freecad
    home-manager
    gtk3
    glib
    gsettings-desktop-schemas
    xdg-desktop-portal
    xdg-desktop-portal-gtk
  ];
in

{
  environment.systemPackages = 
    cli
    ++ network
    ++ gui
    ++ virt
    ++ dev
    ++ sys;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  xdg.portal.enable = true;

  xdg.portal.extraPortals = with pkgs; [
    xdg-desktop-portal-gtk
  ];
}
