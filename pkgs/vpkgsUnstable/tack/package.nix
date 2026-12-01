{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-11-30";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "cf30607239a0d731da1dae82926d39bc5d210c60";
            hash = "sha256-X7VJW0G+I2L3glAcbgDkzPgXSOMZ2KXo1Rdnm/w3ETk=";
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
