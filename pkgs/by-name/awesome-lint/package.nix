{
    lib,
    buildNpmPackage,
    fetchFromGitHub,
    jq,
}:
buildNpmPackage (finalAttrs: {
    pname = "awesome-lint";
    version = "2.3.0";
    __structuredAttrs = true;

    src = fetchFromGitHub {
        owner = "sindresorhus";
        repo = "awesome-lint";
        tag = "v${finalAttrs.version}";
        hash = "sha256-ueznZeWYItuHhmUN7az+A2ZqsQFoMZlfn/tzwR9JH9A=";
        fetchSubmodules = true;
    };

    postPatch = ''
        rm .npmrc
        ${lib.getExe jq} 'del(.devDependencies)' package.json > package.json.tmp
        mv package.json.tmp package.json
        cp ${./package-lock.json} package-lock.json
    '';

    npmDepsHash = "sha256-n6l95DrQRRQX6eIU+2uHUlY9f8IRhdQRAcg+z25JbzY=";

    dontNpmBuild = true;

    meta = {
        description = "Linter for Awesome lists";
        homepage = "https://github.com/sindresorhus/awesome-lint";
        changelog = "https://github.com/sindresorhus/awesome-lint/releases/tag/${finalAttrs.src.tag}";
        license = lib.licenses.mit;
        mainProgram = "awesome-lint";
    };
})
