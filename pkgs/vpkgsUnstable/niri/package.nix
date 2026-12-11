{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-11";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "98bb15a967def7d9069d1888d0719b04ca8cfdab";
            hash = "sha256-6sexrq3jjbfJCUQ1pAaRQ/Zzg6EqWs7aHijRXqoZ64c=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "smithay-0.7.0" = "sha256-dNGbMXg5wDKJulX9X+xK8uK1Ux9Ar6C3feY+9kMIS88=";
            };
        };

        env = prevAttrs.env // {
            NIRI_BUILD_VERSION_STRING = finalAttrs.version;
        };

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
