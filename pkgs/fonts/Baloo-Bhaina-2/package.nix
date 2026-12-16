{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "Baloo-Bhaina-2";
    version = "2026-12-14";

    src = fetchFromGitHub {
        owner = "google";
        repo = "fonts";
        rev = "99c71a05dd6b9e1224bd42d3ecef52ad91f72f65";
        sparseCheckout = [ "ofl/baloobhaina2" ];
        hash = "sha256-4bYkYQmdN3Ls/rMJHjvVomX2mnoIqu50bE7Abs72AEI=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 ofl/baloobhaina2/*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Rounded variable sans-serif with Odia and Latin support";
        homepage = "https://github.com/google/fonts/tree/main/ofl/baloobhaina2";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
