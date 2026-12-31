{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-31";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "2741f7199d35ac2faddd8fc74308a0e38a141655";
            hash = "sha256-mUYfI5lbwkV+JiMpxanKvu4cvsJfK4gISxoOIbumCg8=";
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
