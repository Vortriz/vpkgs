{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-24";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "8ba4e3b070cd9fdbf86cb5f262159a38121b2dc2";
            hash = "sha256-yZVYImOOEbgE+R0eVZ8Jo6p0sXH6d8xzPOUE+qi5kZI=";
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
