{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-19";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "5e10102d8fb6c0273ac4993cf025c094972d601e";
            hash = "sha256-SuBL/9I0OG7dN4e88aXGN/vrXq1u9ndENz5Dd8d6alM=";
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
