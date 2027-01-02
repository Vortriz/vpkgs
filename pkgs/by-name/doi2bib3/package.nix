{
    lib,
    python3Packages,
    fetchFromGitHub,
    nix-update-script,
}:
python3Packages.buildPythonApplication (finalAttrs: {
    pname = "doi2bib3";
    version = "1.8.5";
    pyproject = true;

    src = fetchFromGitHub {
        owner = "archisman-panigrahi";
        repo = "doi2bib3";
        tag = "v${finalAttrs.version}";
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

    passthru.updateScript = nix-update-script { };

    meta = {
        description = "DOI/arXiv → BibTeX command line utility";
        homepage = "https://github.com/archisman-panigrahi/doi2bib3";
        license = lib.licenses.gpl3Only;
        mainProgram = "doi2bib3";
    };
})
