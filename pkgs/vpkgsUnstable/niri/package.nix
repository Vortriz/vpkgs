{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.12-unstable-2026-12-31";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "3f60840880056a66f33aba950c3b2d46b3351ded";
            hash = "sha256-ql0Xyh3dyH5rqK7X2wP8Blv+XjConK+hxxAC4Jj/i+A=";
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

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
