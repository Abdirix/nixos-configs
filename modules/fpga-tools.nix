{ pkgs, ... }:

let
  xilinxVersion = "2026.1";
  xilinxRoot = "/opt/Xilinx/${xilinxVersion}";

  xilinx-fhs = pkgs.buildFHSEnv {
    name = "xilinx-fhs";

    targetPkgs = pkgs: with pkgs; [
      bash
      coreutils
      gcc
      libuuid
      ncurses
      ncurses5
      zlib
      libpng
      ncurses
      libxml2
      pixman

      glib
      fontconfig
      freetype

      libX11
      libXext
      libXrender
      libXtst
      libXi
      libXft
      libxcb

      gtk2
      gtk3

      unzip
      zip
      gnutar
      gzip
      which
      file
    ];

    extraBwrapArgs = [
      "--bind"
      "/opt/Xilinx"
      "/opt/Xilinx"
    ];

    runScript = "bash";

    profile = ''
      export SHELL=/bin/bash
      if [ -f "${xilinxRoot}/Vitis/settings64.sh" ]; then
        source "${xilinxRoot}/Vitis/settings64.sh"
      fi
    '';
  };

  # Keep the old entry point working for existing scripts and habits.
  vivado-fhs-compat = pkgs.writeShellScriptBin "vivado-fhs" ''
    exec ${xilinx-fhs}/bin/xilinx-fhs "$@"
  '';
in
{
  environment.systemPackages = [
    xilinx-fhs
    vivado-fhs-compat
  ];
}
