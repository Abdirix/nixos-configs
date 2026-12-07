{ ... }:

{
  # Project repositories own their exact compilers and libraries through
  # standalone flakes.  This module only supplies host-level capabilities.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Sentinel creates its TAP device inside an unprivileged user/network
  # namespace, so it does not need host-wide CAP_NET_ADMIN or CAP_NET_RAW.
  security.allowUserNamespaces = true;
  boot.kernelModules = [ "tun" ];
}
