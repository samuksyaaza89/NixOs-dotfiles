# hosts/galaxybook2/default.nix
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/desktop/gaming.nix
  ];

  # Boot / GRUB (UEFI)
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev"; # necessário quando efiSupport = true
  };
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "smks";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";
}
