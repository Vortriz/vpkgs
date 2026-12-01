{
    org-freedesktop-filemanager1-common,
    fetchFromGitHub,
    dbus,
    systemdLibs,
    glib,
    nix-update-script,
}:
org-freedesktop-filemanager1-common.overrideAttrs (
    _finalAttrs: prevAttrs: {
        version = "0-unstable-2026-11-09";

        src = fetchFromGitHub {
            owner = "boydaihungst";
            repo = "org.freedesktop.FileManager1.common";
            rev = "3254f383d30bf898153b927407f5a20c4ac069f4";
            hash = "sha256-T0KMAAn2lqkgAC66poCOjEebu/uqY3PIGMCe2dCmZRM=";
        };

        buildInputs = [
            dbus
            systemdLibs
            glib
        ];

        mesonFlags = [
            "-Dsystemd=enabled"
        ];

        # Patch wrapper scripts to use Nix store paths
        postPatch = ''
            for wrapper in config/*-wrapper.sh; do
              echo "Patching $wrapper"

              substituteInPlace "$wrapper" \
                --replace-fail "/usr/bin/" ""

              substituteInPlace "$wrapper" \
                --replace 'eval "$termcmd -- ' 'eval "$termcmd ' || true

              chmod +x "$wrapper"
            done
        '';

        postInstall = "";

        passthru = prevAttrs.passthru // {
            updateScript = nix-update-script {
                extraArgs = [ "--version=branch" ];
            };
        };
    }
)
