{ config, pkgs, pkgs-unstable,nixpkgs-ag, ... }: {
  home.packages = with pkgs; [
    nixpkgs-ag.antigravity-ide
    yazi
    zip
    pstree
    iftop
    nethogs
    networkmanagerapplet
  ];
}
