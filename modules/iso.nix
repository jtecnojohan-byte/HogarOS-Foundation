{ config, lib, pkgs, ... }:

{
  networking.hostName = "hogaros";
  networking.networkmanager.enable = true;

  # HF Shell is packaged into the preview ISO; the graphical session
  # will be enabled after the compositor/session integration milestone.
  isoImage.isoName = "hogaros-preview.iso";

  environment.systemPackages = with pkgs; [
    git
    vim
    nano
    curl
    wget
    pciutils
    usbutils
    htop
    (callPackage ../hf-shell/package.nix { })
  ];

  system.stateVersion = "25.11";
}
