{ pkgs, ... }:

let
  vivado-fhs = pkgs.buildFHSEnv {
    name = "vivado-fhs";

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
    '';
  };
in
{
  environment.systemPackages = [
    vivado-fhs
  ];
}
