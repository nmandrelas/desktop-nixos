{ config, pkgs, pkgs-unstable, nixpkgs-ag, ... }: 

let
  # Instantiate the raw flake input into a usable package set with unfree allowed
  ag-pkgs = import nixpkgs-ag {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in
{
  home.packages = with pkgs; [
    ag-pkgs.antigravity-ide
    yazi
    zip
    pstree
    iftop
    nethogs
    networkmanagerapplet
  ];
}
