{ config, pkgs, ... }: {
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  home.packages = with pkgs; [
    brave # browser #
    discord
    spotify # music #
    pavucontrol # Volume control#
    nixfmt-rfc-style # formatter for nix files#
    wget
    thunar # file manager #
    thunar-archive-plugin   # right-click → extract here
    thunar-volman           # auto-mount removable devices
    stremio-linux-shell
  ];
  home.packages = with pkgs; [
    # Unity
    unityhub

    # .NET & Mono framework
    dotnet-sdk_8
    mono

    # JetBrains Rider (if using a GUI IDE)
    jetbrains.rider
    
    # If using Neovim with Roslyn LSP or OmniSharp, the LSP binaries 
    # can also be declared here:
    roslyn-ls
    omnisharp-roslyn
  ];

  # Crucial for IDE language servers (like Roslyn LSP) and Unity 
  # to locate the .NET SDK for code completion and building.
  home.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnet-sdk_8}";
  };
}

