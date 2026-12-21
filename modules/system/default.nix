{ config, pkgs, ... }:

{
    imports = [
    ./keyboard.nix
    ./fonts.nix
  ];
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };

  users.users.smks = {
    isNormalUser = true;
    description = "samuel";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "dialout" ];
    shell = pkgs.zsh;
  };
  services.upower.enable = true;
  programs.zsh.enable = true;
  services.flatpak.enable = true;
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    vim
    htop
    unzip
    neovim
    firefox
    thunar
    abiword
    python3
    arduino-ide
    thunar-volman
    tumbler
    gcc
    nasm
    gnumake
    gdb
    binutils
    strace
    qemu
    tree-sitter
    bubblewrap
    ascii-image-converter
    lldb
    man-pages          # Linux man pages (sections 2, 3, 4, 5, 7)
    man-pages-posix    # POSIX man pages (3p, 1p, 0p)
  ];
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.firefox.enableWidevine = true;
  system.stateVersion = "26.05";

  environment.sessionVariables = {
  NIXOS_OZONE_WL = "1";
};
}
