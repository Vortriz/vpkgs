{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-22";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "c8c137d15ad550a5b955b6079d8cae53525df57a";
            hash = "sha256-mxEbvDM71YkPCQGufO6RPLfsL7vFPCm5AKk9u2aEMTM=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "smithay-0.7.0" = "sha256-r05waY/EGFVaO0FqpAT/jG3G5wmS128uG9dH94JM+uo=";
            };
        };

        env = prevAttrs.env // {
            NIRI_BUILD_VERSION_STRING = finalAttrs.version;
        };

        # [TODO] upstream https://github.com/niri-wm/niri/commit/05a5f8d73eecd359d659975b595129c26b3263cb when new release is cut

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
