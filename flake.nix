{
  description = "Configuration NixOS de Louis";

  # Les branches à suivre. Le commit exact de chacune est noté dans flake.lock.
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      # Home Manager utilise le même nixpkgs que le système.
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, home-manager, ... }:
    {
      # Une entrée par machine. La vraie machine s'ajoutera ici, à côté de « essai ».
      nixosConfigurations.essai = nixpkgs.lib.nixosSystem {
        modules = [
          home-manager.nixosModules.home-manager
          ./hosts/essai
        ];
      };

      # Raccourci : « nix build .#vm » construit la machine virtuelle.
      packages.x86_64-linux.vm = self.nixosConfigurations.essai.config.system.build.vm;
    };
}
