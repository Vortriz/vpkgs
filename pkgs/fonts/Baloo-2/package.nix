{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "Baloo-2";
    version = "2026-12-14";

    src = fetchFromGitHub {
        owner = "google";
        repo = "fonts";
        rev = "99c71a05dd6b9e1224bd42d3ecef52ad91f72f65";
        sparseCheckout = [ "ofl/baloo2" ];
        hash = "sha256-iFDdfB+0bW3bqdZkzp9ID0y8LrizAFZEEpW7kBM0gF4=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 ofl/baloo2/*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Rounded variable sans-serif with Devanagari and Latin support";
        homepage = "https://github.com/google/fonts/tree/main/ofl/baloo2";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
