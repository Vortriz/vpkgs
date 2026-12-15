{
    xwayland-satellite,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
xwayland-satellite.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0.8.3-unstable-2026-12-15";

        src = fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "3830c86cd16dd5bd96d0b3ae962b2f15240e0304";
            hash = "sha256-v71YqwIY+WaS693Gclymz4W+QSiLOh16V3zMPrFw1Ac=";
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
