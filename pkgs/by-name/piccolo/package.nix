{
    lib,
    stdenv,
    fetchFromGitHub,
    meson,
    ninja,
    pkg-config,
    blueprint-compiler,
    desktop-file-utils,
    wrapGAppsHook4,
    cargo,
    rustc,
    rustPlatform,
    cairo,
    gdk-pixbuf,
    glib,
    gtk4,
    libadwaita,
    pango,
    nix-update-script,
}:
stdenv.mkDerivation (finalAttrs: {
    pname = "piccolo";
    version = "0.3.4";
    __structuredAttrs = true;

    src = fetchFromGitHub {
        owner = "Vortriz";
        repo = "Piccolo";
        rev = "ff0f19f9cfe2ec1f6bba3156380be2bf30522d50";
        hash = "sha256-ltlogbkG8IuVO9jaqWe5fLcVEPdf+twdye2lQWJJYfU=";
    };

    cargoDeps = rustPlatform.importCargoLock {
        lockFile = ./Cargo.lock;
    };

    postPatch = ''
        substituteInPlace src/meson.build \
            --replace-fail "'CARGO_HOME': meson.project_build_root() / 'cargo-home'," ""
    '';

    nativeBuildInputs = [
        meson
        ninja
        pkg-config
        blueprint-compiler
        desktop-file-utils
        wrapGAppsHook4
        cargo
        rustc
        rustPlatform.cargoSetupHook
    ];

    buildInputs = [
        cairo
        gdk-pixbuf
        glib
        gtk4
        libadwaita
        pango
    ];

    passthru.updateScript = nix-update-script { };

    meta = {
        description = "A delightful color picker and selector for Linux";
        homepage = "https://github.com/Azakidev/Piccolo";
        changelog = "https://github.com/Azakidev/Piccolo/releases/tag/${finalAttrs.src.tag}";
        license = lib.licenses.mit;
        mainProgram = "piccolo";
    };
})
