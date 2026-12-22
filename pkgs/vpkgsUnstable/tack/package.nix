{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-21";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "1b6636b17927411eb72786824c9af72eccc380fc";
            hash = "sha256-t7rEsteYsjubqro0/5aRFT97Ny4NQu4LDlp8VP88oLs=";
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
