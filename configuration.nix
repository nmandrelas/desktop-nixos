# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs,pkgs-unstable, inputs, lib, hostType, ... }:

{
  imports = [ # Include the results of the hardware scan.
    ./system/essentials.nix
    ./system/games.nix
    ./system/programming.nix
    ./system/work.nix
    ./system/hyprland.nix
    ./system/packages.nix
    ./system/fonts.nix
    ./system/home_drivers.nix
  ]
  ++ lib.optionals (hostType == "desktop") [
    ./system/graphics.nix
    ./hardware-configuration.nix
  ]
  ++ lib.optionals (hostType == "laptop") [
    ./laptop-hardware-configuration.nix
    ./system/laptop-graphics.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  services.gnome.gnome-keyring.enable = true;
  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Athens";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  boot.kernel.sysctl = {
    "fs.inotify.max_user_watches" = 524288;
  };
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "el_GR.UTF-8";
    LC_IDENTIFICATION = "el_GR.UTF-8";
    LC_MEASUREMENT = "el_GR.UTF-8";
    LC_MONETARY = "el_GR.UTF-8";
    LC_NAME = "el_GR.UTF-8";
    LC_NUMERIC = "el_GR.UTF-8";
    LC_PAPER = "el_GR.UTF-8";
    LC_TELEPHONE = "el_GR.UTF-8";
    LC_TIME = "el_GR.UTF-8";
  };

  # Flake support#
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;

    # Configure keymap in X11
    xkb = {
      layout = "us,gr";
      variant = "";
    };
  };
  services.displayManager.gdm.enable = true;
  
  services.displayManager.autoLogin = {
    # Enable automatic login for the user.
    enable = true;
    user = "makys";
  };
  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;

    pulse.enable = true;
    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;    
  
  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.makys = {
    isNormalUser = true;
    description = "makys";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # boot.kernel.sysctl = {
  #   "net.ipv4.ping_group_range" = "0 2147483647";
  # };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Skip openldap's flaky syncreplication test (test017) which fails
  # non-deterministically in Nix's sandboxed build environment due to timing.
  # openldap runs tests via `make test` inside the build, not a stdenv checkPhase,
  # so we must also clear checkPhase/preCheck/postCheck explicitly.
  nixpkgs.overlays = [
    (final: prev: {
      openldap = prev.openldap.overrideAttrs (_: {
        doCheck = false;
        checkPhase = "";
        preCheck = "";
        postCheck = "";
      });
    })
  ];

  programs.dconf.enable = true;

  #execute non nix executables#
  #https://github.com/nix-community/nix-ld#
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    # Add common libraries extensions often need
    stdenv.cc.cc
    openssl
    zlib
    curl
  ];

  # CRITICAL: Enables Trash, mounting, and network shares
  services.gvfs.enable = true;

  # Optional: Enables thumbnail generation for images and videos
  services.tumbler.enable = true;
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
  networking.enableIPv6 = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
