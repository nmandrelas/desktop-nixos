{ config, pkgs, ... }: {
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    home-manager
    unzip
  ];
  services = {
    gvfs.enable = true;          # essential for trash, network shares, mounts in Thunar
    tumbler.enable = true;       # thumbnailer for Thunar #
  };
  environment.sessionVariables = {
    BROWSER_PASSWORD_STORE = "basic"; # hyprland + brave
  };
  environment.systemPackages = with pkgs; [
   nautilus
  
    # Optional but recommended integrations
   nautilus-python  # Enables python extensions
   sushi            # Quick previewer (press Space on a file)
    file-roller      # Archive extraction
  ];
}

