{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-10";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "9402a3b42d9638ab71c08a074e4755730ecb7a61";
            hash = "sha256-dxoyn56hF0karF5GHImcaacMRMTEgOBUMczB423ih1U=";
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
