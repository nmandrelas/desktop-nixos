{ config, pkgs, pkgs-unstable, nixpkgs-ag, ... }: 

let
  # 1. Instantiate the raw flake input
  ag-pkgs = import nixpkgs-ag {
    system = pkgs.system;
    config.allowUnfree = true;
  };

  # 2. Wrap the proprietary binary to point to the correct NixOS certificate store
  wrapped-ag-ide = pkgs.symlinkJoin {
    name = "antigravity-ide-wrapped";
    paths = [ ag-pkgs.antigravity-ide ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/antigravity-ide \
        --set NIX_SSL_CERT_FILE "/etc/ssl/certs/ca-certificates.crt" \
        --set SSL_CERT_FILE "/etc/ssl/certs/ca-certificates.crt"
    '';
  };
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
