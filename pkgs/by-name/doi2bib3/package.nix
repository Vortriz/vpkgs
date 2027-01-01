{
    lib,
    python3Packages,
    fetchFromGitHub,
    nix-update-script,
}:
python3Packages.buildPythonApplication {
    pname = "doi2bib3";
    version = "1.8.5-unstable-2026-12-31";
    pyproject = true;

    src = fetchFromGitHub {
        owner = "archisman-panigrahi";
        repo = "doi2bib3";
        rev = "5edea76409df9a1c2df9f39c05bc4ef80d789ed1";
        hash = "sha256-GMQk4UnKqHj0deFiN++54BLu/RU6t7+p3UpOEs79caM=";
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
