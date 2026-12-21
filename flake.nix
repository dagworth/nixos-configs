{
     inputs = {
          nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
          home-manager.url = "github:nix-community/home-manager/release-26.05";
          home-manager.inputs.nixpkgs.follows = "nixpkgs";

          spotx.url = "github:SpotX-Official/SpotX-Nix/d1272d856bc132898aa6fad7f6d2ab8b9cb9ac66";
     };

     outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
          nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
               specialArgs = { inherit inputs; };
               modules = [
                    ./configuration.nix
                    home-manager.nixosModules.home-manager
               ];
          };
     };
}