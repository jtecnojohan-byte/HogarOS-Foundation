{ config, lib, pkgs, ... }:

{
  networking.hostName = "hogaros";
  networking.networkmanager.enable = true;

  # First milestone: a bootable text-mode installer/development image.
  # The custom HF desktop shell will be added in a later milestone.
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
  ];

  system.stateVersion = "25.11";
}
