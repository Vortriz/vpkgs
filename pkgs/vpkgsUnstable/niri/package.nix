{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-12";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "87b894424e1e190517690de099542679a0eddb97";
            hash = "sha256-HBdZ+IRbdb74XDYTrJYAf0iVL8wj6y48eXt6D/otzes=";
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

        # [TODO] upstream https://github.com/niri-wm/niri/commit/05a5f8d73eecd359d659975b595129c26b3263cb when new release is cut

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
