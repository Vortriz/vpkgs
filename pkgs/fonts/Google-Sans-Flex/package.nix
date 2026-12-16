{
    stdenvNoCC,
    fetchFromGitHub,
    lib,
}:
stdenvNoCC.mkDerivation {
    pname = "Google-Sans-Flex";
    version = "2026-12-14";

    src = fetchFromGitHub {
        owner = "google";
        repo = "fonts";
        rev = "99c71a05dd6b9e1224bd42d3ecef52ad91f72f65";
        sparseCheckout = [ "ofl/googlesansflex" ];
        hash = "sha256-sCC2k0Mqoipo2TUdFEZLCiMv/f6erv9WnEWK0WwyF4s=";
    };

    phases = [
        "unpackPhase"
        "installPhase"
    ];

    installPhase = ''
        install -Dm644 ofl/googlesansflex/*.ttf -t $out/share/fonts/truetype
    '';

    meta = {
        description = "Flexible variable sans-serif with adjustable roundness, optical size, slant, width, and weight";
        homepage = "https://github.com/google/fonts/tree/main/ofl/googlesansflex";
        license = lib.licenses.ofl;
        platforms = lib.platforms.all;
    };
}
