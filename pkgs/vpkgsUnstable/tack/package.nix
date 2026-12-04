{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-03";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "c13fa67a332494eb085c39b284a0766383fd6064";
            hash = "sha256-b4cnnIxID/tmXyRJsAecDzMNky9jHiXsN7rNgAJ8Vg0=";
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
