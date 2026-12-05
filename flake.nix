{
  description = "NixOS rex test fleet";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
  };

  outputs =
    { nixpkgs, rex, ... }:
    let
      targets = {
        rex1 = "192.168.0.101";
        rex2 = "192.168.0.102";
        rex3 = "192.168.0.103";
      };

      mkHost =
        name: _address:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            rex.nixosModules.default
            ./modules/base.nix
            ./hosts/${name}/configuration.nix
            { networking.hostName = name; }
          ];
        };
    in
    {
      nixosConfigurations = builtins.mapAttrs mkHost targets;
    };
}
