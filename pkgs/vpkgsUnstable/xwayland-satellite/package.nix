{
    xwayland-satellite,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
xwayland-satellite.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0.8.3-unstable-2026-12-28";

        src = fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "fbeec711ad2cbd04f926c54ebd9e2c03fc5d1f8a";
            hash = "sha256-hhy2zKirP7X/O69iAuI/GKRLEjVOytm46IRewKyKmfU=";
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
