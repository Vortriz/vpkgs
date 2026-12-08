{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-07";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "ddeb38a19587b5054a16ded40305b8984896ba2b";
            hash = "sha256-iadHF9f6yQJQZpzGoK+1jls+yaGDZ/Ob6rpDVsbbH7c=";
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
