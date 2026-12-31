{
    lib,
    python3Packages,
    fetchFromGitHub,
    nix-update-script,
}:
python3Packages.buildPythonApplication {
    pname = "doi2bib3";
    version = "1.8.5-unstable-2026-12-30";
    pyproject = true;

    src = fetchFromGitHub {
        owner = "archisman-panigrahi";
        repo = "doi2bib3";
        rev = "808c876978522531ed00113636d58ba9772d26da";
        hash = "sha256-U+owzTm5m/gvhsVtPAX8fWYjqydU6fjcV3gtABSyGqI=";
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
