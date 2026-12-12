{
  nixpkgs,
  systems,
}: rec {
  forAllSystems = f: nixpkgs.lib.genAttrs systems (name: f name);
  logPkgLine = drv: ''
    echo "- [${drv.meta.mainProgram}]: v${drv.version}"
  '';
  logWelcome = name: ver: drvs: (
    ''
      printf "\n%s\n" "=========================="
      echo "> GRAYSON'S DEV SHELLS"
      printf "%s\n" "=========================="
      echo "Using [${name}] v${ver}"
      echo ""
    ''
    + (builtins.concatStringsSep "\n" (map logPkgLine drvs))
    + ''
      printf "%s\n" "=========================="
      echo "> END GRAYSON'S DEV SHELLS"
      printf "%s\n\n" "=========================="
    ''
  );
  mkDevShells = system: shells:
    builtins.mapAttrs (name: func: let
      pkgs = nixpkgs.legacyPackages.${system};
      args = func pkgs;
    in
      pkgs.mkShell (args
        // {
          shellHook = logWelcome name args.version args.packages;
        }))
    shells;
}
