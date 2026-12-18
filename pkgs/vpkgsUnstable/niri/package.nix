{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-17";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "1c42182a3e4bc9718dfbd7075c3a18247b14f07c";
            hash = "sha256-l4Nxd2iXhbpQkBG86RzsVwpefp41x8b6rQxfnDNKoec=";
        };

        cargoDeps = rustPlatform.importCargoLock {
            lockFile = ./Cargo.lock;
            outputHashes = {
                "libdisplay-info-0.3.0" = "sha256-aP/ZTATArRJDxAf8vXTVBh+UFQTVungUYXk5ifr70rI=";
                "smithay-0.7.0" = "sha256-xIE9E7KtlZttOfSjlSUK/Jqmqh8nBnwmfk4JCt9Tyho=";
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
