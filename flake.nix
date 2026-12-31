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
        inputs.flake-parts.lib.mkFlake { inherit inputs self; } {
            systems = import inputs.systems;

            _module.args.utils = import ./flake/utils.nix;

            imports = [
                ./flake/packages.nix
                ./flake/devshell.nix
                ./flake/treefmt.nix
            ];
        };

    inputs = {
        empty = {
            url = "file:///dev/null";
            flake = false;
        };
        nixpkgs.follows = "empty";
        systems.follows = "empty";
    };
}
