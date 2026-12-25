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
            rev = "1e4e4decf0a7ce63eaa5987d8d742f1f25155f05";
            hash = "sha256-+gQDWkl4fR7eLwWRKIixNNaC0oUysghLT9Qp5DIqyHk=";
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
