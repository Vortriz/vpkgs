{
    xwayland-satellite,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
xwayland-satellite.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0.8.3-unstable-2026-12-17";

        src = fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "eede1fd60293f2d2b49d4cbd7fb884b493e27854";
            hash = "sha256-93Knofs1oM9JxC6/+agzL1f+KUGgI3bh4ZFUAVTUxxA=";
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
