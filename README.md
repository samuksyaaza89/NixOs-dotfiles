# NixOS dotfiles

Configuração modular com flakes para um Samsung Galaxy Book 2.

niri · Noctalia · Home Manager · kitty · Iosevka

## Estrutura

```
.
├── flake.nix
├── flake.lock
├── hosts/
│   └── smks/
│       ├── default.nix
│       └── hardware-configuration.nix
├── modules/
│   ├── home-manager.nix
│   ├── desktop/
│   │   ├── gaming.nix
│   │   └── niri.nix
│   └── system/
│       ├── default.nix
│       ├── fonts.nix
│       └── keyboard.nix
└── home/
    ├── default.nix
    ├── apps.nix
    ├── gtk.nix
    ├── kitty.nix
    ├── niri.nix
    ├── niri/
    │   └── config.kdl
    ├── spicetify.nix
    └── zen-browser.nix
```

## Uso

O repositório deve ficar em `/etc/nixos`.

    sudo nixos-rebuild switch --flake /etc/nixos#smks

O `hardware-configuration.nix` é específico desta máquina: gere o seu.
