{ config, lib, pkgs, ... }:

{
  networking.hostName = "hogaros-preview";
  networking.networkmanager.enable = true;

  boot.supportedFilesystems = [ "btrfs" ];

  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    nano
    vim
    pciutils
    usbutils
    lshw
  ];

  # Early text-mode installer/development image, not the finished desktop OS.
  isoImage.isoName = "HogarOS-Preview-0.1.0-x86_64.iso";
  isoImage.volumeID = "HOGAROS_PREVIEW";

  system.stateVersion = "25.11";
}
