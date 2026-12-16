{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "NotoSansMath-Rounded";
    version = "2026-12-16";

    src = fetchFromGitHub {
        owner = "pseudofractal";
        repo = "fonts";
        rev = "3f83c74c6809d4b7be2246ccf9fa85c8c11482ee";
        hash = "sha256-abd7bbvia597uNXR4xJ0X8bnvfNwXvGjSXjCk6ULq7M=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 NotoSansMath-Rounded/*.otf -t $out/share/fonts/opentype
    '';

    meta = {
        description = "Noto Sans Math v3 with rounded corners";
        homepage = "https://github.com/pseudofractal/fonts";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
