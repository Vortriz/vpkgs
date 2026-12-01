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

            _module.args.utils = import ./utils.nix;

            imports = [
                ./packages.nix
                ./devshell.nix
                ./treefmt.nix
            ];
        };

    inputs = {
        empty = {
            url = "file:///dev/null";
            flake = false;
        };
        nixpkgs.follows = "empty";
    };
}
