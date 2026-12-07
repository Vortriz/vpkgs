{
    perSystem =
        { self', pkgs, ... }:
        {
            devShells.default = pkgs.mkShellNoCC {
                packages =
                    with pkgs;
                    [
                        nix-init
                        nix-fast-build
                        nix-update
                        fish
                    ]
                    ++ [ self'.legacyPackages.vpkgsUnstable.tack ];

                TACK_NIX_CONF_TOKENS = 1;
                NIX_PATH = "nixpkgs=${pkgs.path}";

                shellHook = "git pull";
            };
        };
}
