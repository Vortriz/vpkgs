{
    lib,
    python3Packages,
    fetchFromGitHub,
    nix-update-script,
}:
python3Packages.buildPythonApplication {
    pname = "doi2bib3";
    version = "1.8.1-unstable-2026-11-10";
    pyproject = true;

    src = fetchFromGitHub {
        owner = "archisman-panigrahi";
        repo = "doi2bib3";
        rev = "6884ed9b730d2ff05f055b976f0e7815120675bf";
        hash = "sha256-1cooKTy2u2+ouDbBdC9kk18/M9UoUe03YsXqNH2/0d8=";
    };

    build-system = with python3Packages; [
        setuptools
        wheel
    ];

    dependencies = with python3Packages; [
        bibtexparser
        requests
        pylatexenc
    ];

    pythonImportsCheck = [
        "doi2bib3"
    ];

    passthru.updateScript = nix-update-script {
        extraArgs = [ "--version=branch" ];
    };

    meta = {
        description = "DOI/arXiv → BibTeX command line utility";
        homepage = "https://github.com/archisman-panigrahi/doi2bib3";
        license = lib.licenses.gpl3Only;
        mainProgram = "doi2bib3";
    };
}
