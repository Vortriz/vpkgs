{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.12-unstable-2027-01-01";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "e311ceca1d2f248b7df1d98ecafd8afc9742c1dd";
            hash = "sha256-jRKuARbavm9/B+8iUkN+fw9ikXEBuQ6PoKCMMVLWH+w=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "smithay-0.7.0" = "sha256-r05waY/EGFVaO0FqpAT/jG3G5wmS128uG9dH94JM+uo=";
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
