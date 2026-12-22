{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-21";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "e94de1414e75f4940aa8b2faf99573c44081efd7";
            hash = "sha256-BilYVImDwKlDN0AtHnHbVMkyqgbW2Zzz45amhriWzV8=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "libdisplay-info-0.3.0" = "sha256-aP/ZTATArRJDxAf8vXTVBh+UFQTVungUYXk5ifr70rI=";
                "smithay-0.7.0" = "sha256-19kKXUdS/dTRBUkJJoyauS6znT0I7uQcozA5VeNTyo8=";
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
