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
    vlc
    notepad-next
    (pkgs.symlinkJoin {
      name = "unityhub-wrapped";
      paths = [ (pkgs.unityhub.override { extraLibs = pkgs: [ pkgs.ncurses pkgs.ncurses5 ]; }) ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/unityhub \
          --set LD_LIBRARY_PATH /usr/lib:/usr/lib64
      '';
    })
    dotnet-sdk_8
    mono
    jetbrains.rider
    roslyn-ls
    omnisharp-roslyn
  ];

  home.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnet-sdk_8}";
  };
}

