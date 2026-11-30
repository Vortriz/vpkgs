{
    description = "My pkgs";

    outputs =
        { self, ... }@args:
        let
            inputs = (import ./.tack) {
                overrides = args.tackOverrides or { };
                flakeInputs = args;
            };
        in
        inputs.flake-parts.lib.mkFlake { inherit inputs self; } (
            { utils, ... }: {
                systems = import inputs.systems;

                _module.args.utils = import ./utils.nix;

                imports = [
                    ./packages.nix
                    ./devshell.nix
                    ./treefmt.nix
                ];

                flake = {
                    overlays = {
                        default =
                            final: prev:
                            (prev.lib.packagesFromDirectoryRecursive {
                                callPackage = prev.lib.callPackageWith (
                                    final
                                    // {
                                        inherit inputs;
                                        inherit (utils) timestampToDate;
                                    }
                                );
                                directory = ./pkgs/by-name;
                            });

                        vpkgsUnstable = _final: prev: {
                            vpkgsUnstable =
                                # taken from diniamo/niqspkgs
                                let
                                    fromInputs = [
                                        "tack"
                                    ];
                                    inherit (prev.stdenv.hostPlatform) system;
                                in
                                builtins.listToAttrs (
                                    map (input: {
                                        name = input;
                                        value = inputs.${input}.packages.${system}.default;
                                    }) fromInputs
                                )
                                // (with inputs.niri.packages.${system}; {
                                    niri = niri-unstable;
                                    xwayland-satellite = xwayland-satellite-unstable;
                                });
                        };
                    };

                    homeModules = import ./modules/home-manager;
                };
            }
        );

    inputs = {
        empty = {
            url = "file:///dev/null";
            flake = false;
        };
        nixpkgs.follows = "empty";
    };
}
