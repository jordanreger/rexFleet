{
  description = "3-node NixOS fleet for Rex";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
  };

  outputs = { nixpkgs, rex, ... }:
    let
      mkNode = hostName: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit rex; };
        modules = [
          ./hardware-configuration.nix
          ./common.nix
          { networking.hostName = hostName; }
        ];
      };
    in {
      nixosConfigurations = {
        rex1 = mkNode "rex1";
        rex2 = mkNode "rex2";
        rex3 = mkNode "rex3";
      };
    };
}
