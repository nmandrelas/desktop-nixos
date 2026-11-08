{ config, pkgs, pkgs-unstable, nixpkgs-ag, ... }: 

let
  ag-pkgs = import nixpkgs-ag {
    system = pkgs.system;
    config.allowUnfree = true;
  };

  # 1. The FHS sandbox that tricks the IDE into thinking it's on Ubuntu
  ag-fhs-env = pkgs.buildFHSUserEnv {
    name = "antigravity-ide-fhs";
    targetPkgs = pkgs: (with pkgs; [
      ag-pkgs.antigravity-ide
      openssl
      cacert # Injects system certificates into standard /etc/ssl paths
    ]);
    runScript = "antigravity-ide";
  };

  # 2. Re-package it with the desktop icons so Wofi/Hyprland still see it
  wrapped-ag-ide = pkgs.runCommand "antigravity-ide-wrapped" {} ''
    mkdir -p $out/bin $out/share
    
    # Provide the FHS executable
    ln -s ${ag-fhs-env}/bin/antigravity-ide-fhs $out/bin/antigravity-ide
    
    # Copy over the desktop assets (icons, etc.)
    cp -rs ${ag-pkgs.antigravity-ide}/share/* $out/share/
    
    # Force the .desktop file to point to our new FHS wrapper
    if [ -d "$out/share/applications" ]; then
      for f in $out/share/applications/*.desktop; do
        target=$(readlink "$f")
        rm "$f"
        cp "$target" "$f"
        sed -i 's|^Exec=.*|Exec=antigravity-ide|g' "$f"
      done
    fi
  '';
in
{
  home.packages = with pkgs; [
    wrapped-ag-ide
    yazi
    zip
    pstree
    iftop
    nethogs
    networkmanagerapplet
  ];
}
