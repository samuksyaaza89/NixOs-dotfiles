# NixOS dotfiles

Configuração modular com flakes para um Samsung Galaxy Book 2.

niri · Noctalia · Home Manager · kitty · Iosevka

## Estrutura

- `hosts/`: configuração por máquina
- `modules/`: módulos do sistema e do desktop
- `home/`: Home Manager

## Uso

O repositório deve ficar em `/etc/nixos`.

    sudo nixos-rebuild switch --flake /etc/nixos#smks

O `hardware-configuration.nix` é específico desta máquina: gere o seu.
