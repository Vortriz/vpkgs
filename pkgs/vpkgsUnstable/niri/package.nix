{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-11-28";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "0e0d706c3bb7efec978ae4d16190a1c85755dbea";
            hash = "sha256-V9KPVcz3r5dfV6igWF5YJoffyVZhBt6V/AnqVJ3nMk0=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = "${finalAttrs.src}/Cargo.lock";
            outputHashes = {
                "smithay-0.7.0" = "sha256-Yn7oLcMYLdve2COfYBKyr9zYMvGZBdgPeED2oWM4Vpg=";
            };
            allowBuiltinFetchGit = true;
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
