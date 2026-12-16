{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "Goeist";
    version = "2026-11-16";

    src = fetchFromGitHub {
        owner = "shadcn-labs";
        repo = "goeist-font";
        rev = "085f5090d43813e72304b712f6ab8e0630007520";
        sparseCheckout = [ "fonts/Goeist/variable" ];
        hash = "sha256-4yCB9WigY6s3iRE78ByomXW3jXEbpTuj0KDl3g/SgZ4=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 "fonts/Goeist/variable/"*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Rounded variable sans-serif based on Geist";
        homepage = "https://github.com/shadcn-labs/goeist-font";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
