# home/apps.nix
{ config, pkgs, inputs, ... }:

{

  home.packages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    fastfetch
    discord
    libreoffice
    obsidian
    claude-code
  ];
}
