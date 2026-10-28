# EVERYTHING YOU NEED TO RUN HYPRLAND
# WIP
{ config, pkgs, ... }:

{
  #Only for hyprland should be moved in user file
  environment.sessionVariables = {
    #Hint electron apps to use wayland
    NIXOS_OZONE_WL = "1";
  };
  #hyprland + nvidia patches
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  environment.systemPackages = with pkgs; [
    pkgs.waybar
    pkgs.libnotify
    pkgs.wofi
    pkgs.hyprshot
    pkgs.swaynotificationcenter
    pkgs.hyprlock
  ];
}
