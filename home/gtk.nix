# home/gtk.nix
{ config, pkgs, ... }:

let
  whitesur-dark = pkgs.whitesur-gtk-theme.override {
    colorVariants = [ "dark" ];
    themeVariants = [ "default" ];
    opacityVariants = [ "normal" ];
    altVariants = [ "normal" ];  # botões semáforo
  };
in
{
  gtk = {
    enable = true;
    theme = {
      name = "WhiteSur-Dark";
      package = whitesur-dark;
    };
    font = {
      name = "Iosevka Nerd Font";
      package = pkgs.nerd-fonts.iosevka;
      size = 11;
    };
    cursorTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
    gtk4.theme = config.gtk.theme;
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
  };

  home.sessionVariables = {
    GTK_THEME = "WhiteSur-Dark";
  };
}
