# home/spicetify.nix
{ config, pkgs, inputs, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.spicetify-nix.homeManagerModules.default ];

  programs.spicetify = {
    enable = true;

    # theme e colorScheme removidos de prop\u00f3sito — fica sob controle do Marketplace

    enabledExtensions = with spicePkgs.extensions; [
      adblock
      hidePodcasts
      shuffle
      fullAppDisplay
      volumePercentage
    ];

    enabledCustomApps = with spicePkgs.apps; [
      marketplace
    ];
  };
}
