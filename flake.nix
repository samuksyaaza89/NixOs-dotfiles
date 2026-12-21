# ============================================================
# Nix Flake Configuration
# Machine: Samsung Galaxy Book 2
# User:    smks
# Channel: nixos-unstable
# ============================================================
{
  description = "smks";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      noctalia,
      ...
    }:
    let
      system = "x86_64-linux";
      mkSystem =
        modules:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs system; };
          modules = modules ++ [
            noctalia.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home-manager.nix
          ];
        };
    in
    {
      nixosConfigurations.smks = mkSystem [
        ./hosts/smks
        ./modules/system
        ./modules/desktop/niri.nix
      ];
    };
}
