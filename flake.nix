{
  description = "A sample NixOS-on-Lima configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixos-lima = {
      url = "github:nixos-lima/nixos-lima/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-lima, ... }@inputs:
    {
        nixosConfigurations.nixsample-aarch64 = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            nixos-lima.nixosModules.lima
            ./nixos-lima-config.nix
          ];
        };
        nixosConfigurations.nixsample-x86_64 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            nixos-lima.nixosModules.lima
            ./nixos-lima-config.nix
          ];
        };
    };
}
