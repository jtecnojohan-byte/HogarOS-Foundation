{
  description = "HogarOS Foundation - experimental bootable ISO";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.hogaros-iso = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          (nixpkgs.outPath + "/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix")
          ./modules/iso.nix
        ];
      };
    };
}
