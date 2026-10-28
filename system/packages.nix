{ pkgs, pkgs-unstable, ... }: {
  environment.systemPackages = [ 
    pkgs.usbutils
    pkgs.alsa-utils
  ];
}
