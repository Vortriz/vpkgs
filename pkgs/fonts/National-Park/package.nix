{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "National-Park";
    version = "2026-12-14";

    src = fetchFromGitHub {
        owner = "google";
        repo = "fonts";
        rev = "99c71a05dd6b9e1224bd42d3ecef52ad91f72f65";
        sparseCheckout = [ "ofl/nationalpark" ];
        hash = "sha256-aybyo38GVoKbPOSk7sMkWEN6xLgH2wmreszsL1fvvmg=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 ofl/nationalpark/*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Variable sans-serif typeface inspired by U.S. National Park signage";
        homepage = "https://github.com/google/fonts/tree/main/ofl/nationalpark";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
