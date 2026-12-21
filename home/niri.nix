{ config, pkgs, ... }:

{
  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/home/niri/config.kdl";
}
