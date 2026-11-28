{ config, pkgs, inputs, ... }: {
  imports = [
    inputs.gsr-ui.nixosModules.default
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    home-manager
    unzip  
    nautilus
    nautilus-python  # Enables python extensions
    sushi            # Quick previewer (press Space on a file)
    file-roller      # Archive extraction
  ];
  services = {
    gvfs.enable = true;          # essential for trash, network shares, mounts in Thunar
    tumbler.enable = true;       # thumbnailer for Thunar #
  };
  environment.sessionVariables = {
    BROWSER_PASSWORD_STORE = "basic"; # hyprland + brave
  };
  programs.gpu-screen-recorder = {
    package = inputs.gsr-ui.packages.${pkgs.stdenv.hostPlatform.system}.gpu-screen-recorder;
    enable = true;
    ui.enable = true;
  };
}

