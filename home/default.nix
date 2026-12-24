{ config, pkgs, inputs, ... }:
{
  imports = [
    ./gtk.nix
    ./kitty.nix
    ./niri.nix
    ./spicetify.nix
    ./apps.nix
    ./zen-browser.nix
    ./tmux.nix
    inputs.noctalia.homeModules.default
  ];

  home.sessionVariables = {
  EDITOR = "nvim";
  SUDO_EDITOR = "nvim";
};

  home.username = "smks";
  home.homeDirectory = "/home/smks";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
