{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-20";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "9c920dc8906f9601065ee43f28672a4c16635b70";
            hash = "sha256-U/CPLXRS5vsNLKGJz1OxwtF5lL1FtoL8Z7S4/agvSRU=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
        };

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
