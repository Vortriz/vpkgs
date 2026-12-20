{
    inputs,
    self,
    utils,
    ...
}:
let
    byNameAttrs = builtins.attrNames (builtins.readDir ../pkgs/by-name);
in
{
    flake = {
        overlays = {
            default =
                _self: super:
                super.lib.genAttrs byNameAttrs (
                    name: self.legacyPackages.${super.stdenv.hostPlatform.system}.${name}
                );

            vpkgsUnstable = _self: super: {
                inherit (self.legacyPackages.${super.stdenv.hostPlatform.system}) vpkgsUnstable;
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
                (packagesFromDirectoryRecursive {
                    inherit (pkgs) callPackage;
                    directory = ../pkgs/by-name;
                })
                // {
                    vpkgsUnstable = packagesFromDirectoryRecursive {
                        inherit (pkgs) callPackage;
                        directory = ../pkgs/vpkgsUnstable;
                    };
                }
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
