{
    inputs,
    self,
    utils,
    ...
}:
{
    flake = {
        overlays = {
            default =
                _self: super:
                (super.lib.packagesFromDirectoryRecursive {
                    inherit (super) callPackage;
                    directory = ../pkgs/by-name;
                });

            vpkgsUnstable = _self: super: {
                vpkgsUnstable = super.lib.packagesFromDirectoryRecursive {
                    inherit (super) callPackage;
                    directory = ../pkgs/vpkgsUnstable;
                };
            };
        };

        homeModules = import ../modules/home-manager;
    };

    perSystem =
        {
            lib,
            pkgs,
            system,
            ...
        }:
        let
            helpers = import ./helpers.nix pkgs;
            inherit (lib.filesystem) packagesFromDirectoryRecursive;

            base = pkgs // {
                inherit inputs;
                inherit (utils) timestampToDate;
            };
            callYaziPlugin = lib.callPackageWith (base // { inherit (helpers) mkYaziPlugin; });
            callZoteroAddon = lib.callPackageWith (base // { inherit (helpers) mkZoteroAddon; });
        in
        {
            _module.args.pkgs = import inputs.nixpkgs {
                inherit system;
                config.allowUnfree = true;
            };

            legacyPackages =
                (self.overlays.default pkgs pkgs)
                // (self.overlays.vpkgsUnstable pkgs pkgs)
                // {
                    espansoPackages = packagesFromDirectoryRecursive {
                        inherit (pkgs) callPackage;
                        directory = ../pkgs/espansoPackages;
                    };
                }
                // {
                    fonts = packagesFromDirectoryRecursive {
                        inherit (pkgs) callPackage;
                        directory = ../pkgs/fonts;
                    };
                }
                // {
                    yaziPlugins = packagesFromDirectoryRecursive {
                        callPackage = callYaziPlugin;
                        directory = ../pkgs/yaziPlugins;
                    };
                }
                // {
                    zoteroAddons = packagesFromDirectoryRecursive {
                        callPackage = callZoteroAddon;
                        directory = ../pkgs/zoteroAddons;
                    };
                };
        };

}
