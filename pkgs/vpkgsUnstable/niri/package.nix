{
    niri,
    fetchFromGitHub,
    rustPlatform,
    nix-update-script,
}:
niri.overrideAttrs (
    finalAttrs: prevAttrs: {
        version = "26.04-unstable-2026-12-09";

        src = fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "7aa0d0ea570a4d71cc709586a0a709ea9ca97a3a";
            hash = "sha256-2uvZTp5pwgpG3MCqQQl69zBYPCsHLIHUr9d50CXeThU=";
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
