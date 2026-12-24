
# home/kitty.nix

{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "Iosevka Nerd Font";
      size = 14;
    };

    settings = {
      hide_window_decorations = "yes";

      # Fundo levemente transparente
      background_opacity = "0.6";
      background = "#000000";

      # Inicia ou reconecta ao tmux
      shell = "${pkgs.tmux}/bin/tmux new-session -A -s main";

      # Ctrl+Backspace envia Ctrl+W ao shell
      "map ctrl+backspace" = "send_text all \\x17";

      # Desabilita Ctrl+W no Kitty
      "map ctrl+w" = "no_op";
    };
  };
}

