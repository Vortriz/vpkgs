{
    xwayland-satellite,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
xwayland-satellite.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0.8.3-unstable-2026-11-16";

        src = fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "79aaba68930a674540f7deac8a5dd6106cf15dd7";
            hash = "sha256-7NKGOO1TFK1g24FgcG75QrU3YN6VvWIGXVVPsoXdqQk=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
        };

        patches = (prevAttrs.patches or []) ++ [
            ./570.patch
        ];

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
