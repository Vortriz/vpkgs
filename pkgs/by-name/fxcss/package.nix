{
    lib,
    python3Packages,
    fetchFromGitHub,
    installShellFiles,
    nix-update-script,
}:
python3Packages.buildPythonApplication (finalAttrs: {
    pname = "fxcss";
    version = "0.27.0";
    pyproject = true;

    src = fetchFromGitHub {
        owner = "AdamXweb";
        repo = "fxcss";
        tag = "v${finalAttrs.version}";
        hash = "sha256-T4HpjI9WFgxkwoR1ZyaNgTr8ZL4BEdhuaq0mE4yxLa4=";
    };

    build-system = [
        python3Packages.setuptools
    ];

    dependencies = [
        python3Packages.pillow
    ];

    nativeBuildInputs = [
        installShellFiles
    ];

    postInstall = ''
        installShellCompletion --cmd fxcss \
            --bash <($out/bin/fxcss completions bash) \
            --fish <($out/bin/fxcss completions fish) \
            --zsh <($out/bin/fxcss completions zsh)
    '';

    pythonImportsCheck = [
        "fxcss"
    ];

    passthru.updateScript = nix-update-script { };

    meta = {
        description = "Live-reload, inspect and screenshot-test Firefox userChrome.css themes";
        homepage = "https://github.com/AdamXweb/fxcss";
        changelog = "https://github.com/AdamXweb/fxcss/releases/tag/${finalAttrs.src.tag}";
        license = lib.licenses.mit;
        mainProgram = "fxcss";
    };
})
