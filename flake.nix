{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=release-26.11";

  outputs = {nixpkgs, ...}: let
    version = "1.0.0";
    systems = ["x86_64-linux"];
    lib = import ./lib.nix {inherit nixpkgs systems;};

    shells = {
      php = pkgs: {
        inherit version;
        packages = with pkgs; [
          php
          phpPackages.composer
        ];
      };
      nodejs = pkgs: {
        inherit version;
        packages = with pkgs; [
          nodejs
          pnpm
          typescript
          typescript-language-server
          biome
          vitejs
        ];
      };
    };
  in {
    devShells = lib.forAllSystems (system: lib.mkDevShells system shells);
    formatter = lib.forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
  };
}
