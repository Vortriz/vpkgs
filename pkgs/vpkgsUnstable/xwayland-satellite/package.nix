{
    xwayland-satellite,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
xwayland-satellite.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0.8.3-unstable-2026-12-31";

        src = fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "b07912ded57dfbddfc1621cfafddcf88b4912f07";
            hash = "sha256-OaRalegx6K3BbfEqCusMmyo7jDBvrfxa2/fjKRVrJvI=";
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
