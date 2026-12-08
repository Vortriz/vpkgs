{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-08";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "0a4060e40ea43000dbcab8a37e0e9af307e9bbfc";
            hash = "sha256-YZFb+3n9pd6MsFSHPBt0WIF0fYcF74A1dw3SQuyRQLw=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "smithay-0.7.0" = "sha256-gjbI1wqVlRfQdkyamYK/NXGw+3Kq0bTpCI26H4Bd/ow=";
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
