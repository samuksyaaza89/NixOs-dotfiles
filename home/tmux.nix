# home/tmux.nix

{ config, pkgs, lib, ... }:

let
  tmux-minimal-theme = pkgs.fetchFromGitHub {
    owner = "binoymanoj";
    repo = "tmux-minimal-theme";
    rev = "master";
    hash = "sha256-1/3Ry72H3rn33ppCBoj0YkvHWEDtvYdVVYoYJ2e7jU4=";
  };
in
{
  programs.tmux = {
    enable = true;
    package = pkgs.tmux;
    terminal = "tmux-256color";
    mouse = true;
    baseIndex = 1;
    escapeTime = 10;
    historyLimit = 50000;
    keyMode = "vi";
    customPaneNavigationAndResize = true;

    plugins = with pkgs.tmuxPlugins; [
      sensible
      vim-tmux-navigator
      yank
      extrakto
      tmux-fzf
      fzf-tmux-url
      {
        plugin = resurrect;
        extraConfig = ''
          set -g @resurrect-capture-pane-contents 'on'
        '';
      }
      {
        # precisa ser o último; o tema carrega antes dele
        plugin = continuum;
        extraConfig = ''
          set -g @minimal_theme_bg_color "#1A1D23"
          set -g @minimal_theme_active_color "#b4befe"
          set -g @minimal_theme_inactive_color "#6c7086"
          set -g @minimal_theme_text_color "#cdd6f4"
          set -g @minimal_theme_accent_color "#b4befe"
          set -g @minimal_theme_border_color "#44475a"
          run-shell "${pkgs.bash}/bin/bash ${tmux-minimal-theme}/minimal.tmux"

          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '10'
        '';
      }
    ];

    extraConfig = ''
      set -g renumber-windows on
      set -g set-clipboard on
      set -as terminal-features ",xterm-kitty:RGB"

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"

      bind -n M-h previous-window
      bind -n M-l next-window

      bind g display-popup -E -w 90% -h 90% -d "#{pane_current_path}" lazygit
      bind t display-popup -E -w 70% -h 70% -d "#{pane_current_path}"
    '';
  };

  home.packages = with pkgs; [
    procps
    lazygit
    wl-clipboard
    fzf
  ];
}
