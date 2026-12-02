pkgs: {
    inherit (pkgs.yaziPlugins) mkYaziPlugin;

    mkZoteroAddon =
        {
            pname,
            version,
            src,
            meta,
            ...
        }:
        pkgs.stdenvNoCC.mkDerivation {
            inherit pname version src;

            dontUnpack = true;

            nativeBuildInputs = [
                pkgs.unzip
                pkgs.jq
            ];

            installPhase = ''
                runHook preInstall

                addonId=$(unzip -p "$src" manifest.json | jq -er '.applications.zotero.id')
                install -Dm 644 $src "$out/share/zotero/extensions/$addonId.xpi"

                runHook postInstall
            '';

            inherit meta;
        };
}
