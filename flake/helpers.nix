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
                install -Dm 644 $src "$out/share/zotero/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}/$addonId.xpi"

                runHook postInstall
            '';

            inherit meta;
        };
}
