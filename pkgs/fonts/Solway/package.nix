{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "Solway";
    version = "2026-12-14";

    src = fetchFromGitHub {
        owner = "google";
        repo = "fonts";
        rev = "99c71a05dd6b9e1224bd42d3ecef52ad91f72f65";
        sparseCheckout = [ "ofl/solway" ];
        hash = "sha256-QeFcm+187hH0PHFUOUFJJkFmnF4YN7o4Mjh6HpIjKTY=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 ofl/solway/*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Friendly slab-serif typeface family";
        homepage = "https://github.com/google/fonts/tree/main/ofl/solway";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
