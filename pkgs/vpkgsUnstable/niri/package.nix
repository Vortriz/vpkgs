{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-04";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "531038d81871ab68c5d279156333ff52bee4df4b";
            hash = "sha256-aPNggYKRA8cPowey7YDvl7z32atfVi90YDJcBReNJQI=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "smithay-0.7.0" = "sha256-Yn7oLcMYLdve2COfYBKyr9zYMvGZBdgPeED2oWM4Vpg=";
            };
        };

        env = prevAttrs.env // {
            NIRI_BUILD_VERSION_STRING = finalAttrs.version;
        };

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
