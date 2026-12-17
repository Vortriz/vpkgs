{
    tack,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
tack.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "2.0.0-unstable-2026-12-17";

        src = fetchFromGitHub {
            owner = "manic-systems";
            repo = "tack";
            rev = "c1b75483b4dee11764b2e0afbd356c433926ce61";
            hash = "sha256-0/hW7AIoKrs6n0FARvUkYEjOtp2aiK3hzg6ONbPn66k=";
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
