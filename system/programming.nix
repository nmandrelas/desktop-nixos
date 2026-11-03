{ config, pkgs, pkgs-unstable, ... }: {
  environment.systemPackages = [ ];
  systemd.coredump.enable = true;
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc zlib glib xorg.libX11 xorg.libXext xorg.libXcursor 
    xorg.libXrandr xorg.libXcomposite xorg.libXdamage xorg.libXfixes 
    xorg.libXi xorg.libXrender xorg.libXScrnSaver xorg.libXtst 
    xorg.libxcb alsa-lib dbus dbus-glib gtk3 cairo pango atk 
    at-spi2-atk at-spi2-core cups expat fontconfig freetype libdrm 
    libxkbcommon mesa nspr nss systemd libnotify libuuid libGL 
    vulkan-loader icu openssl ncurses
  ];
}
