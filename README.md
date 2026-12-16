# Vortriz's packages

This is a collection of package expressions and modules for use in my own [dotfiles](https://github.com/Vortriz/dotfiles). The auto-updating packages are managed via [tack](https://github.com/manic-systems/tack).

> [!CAUTION]
> Packages in this repository may be bleeding-edge, meaning they are automatically updated daily with no manual review step. Make sure you understand the stability and security implications before using them.

## Usage

Add this repository to your flake inputs:

```nix
# In your flake.nix

{
    inputs = {
        # Your Nixpkgs input
        nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";

        vpkgs.url = "github:Vortriz/vpkgs";
        # vpkgs.inputs.nixpkgs.follows = "nixpkgs";
        # uncomment the above line if you don't want to utilize
        # my cache (instructions given below)

        # Other inputs
        # ...
    };
}
```

Optionally, you can utilize my cache. Builds are available only for `x86_64-linux`. Do a rebuild once after adding this:

```nix
{
    nix.settings = {
        extra-substituters = [ "https://vortriz.cachix.org" ];
        extra-trusted-public-keys = [ "vortriz.cachix.org-1:j+5MefZe7ymiJVrFW7kgX0maoW/QwxN3EQnDrmd1v2I=" ];
    };
}
```

Then all the packages can be used directly from inputs, through `legacyPackages`:

```nix
{
    inputs,
    pkgs,
    ...
}: {
    # For this to be valid, you need `inputs` in the argset above and vpkgs
    # to be in your `inputs`, as demonstrated in the flake.nix example. You
    # will also need `inputs` to be in your `nixosSystem` call's `specialArgs`
    # or else you will not be able to access `inputs` in your modules.
    environment.systemPackages = [
        inputs.vpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.doi2bib3 # example
        inputs.vpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.espansoPackages.lower-upper # example
    ];
}
```

## Package list

### Regular packages

These packages are not available in nixpkgs.
Available via `legacyPackages` as well as the `default` overlay.

| Package                                                                                                                            | Status                         |
| ---------------------------------------------------------------------------------------------------------------------------------- | ------------------------------ |
| [`doi2bib3`](https://github.com/archisman-panigrahi/doi2bib3)                                                                      | Auto updated (stable releases) |
| [`fxcss`](https://github.com/AdamXweb/fxcss)                                                                                       | Auto updated (stable releases) |
| [`libfprint-focaltech-2808-a658`](https://github.com/Varrkan82/RTS5811-FT9366-fingerprint-linux-driver-with-VID-2808-and-PID-a658) | Pinned                         |
| [`piccolo`](https://github.com/Vortriz/Piccolo)                                                                                    | Pinned                         |

### "Nixpkgs but more unstable" packages

These packages are available in nixpkgs but this repo tracks their source directly.
Available via `legacyPackages` as well as the `vpkgsUnstable` overlay, under `vpkgsUnstable` namespace.

| Package                                                                                                      |
| ------------------------------------------------------------------------------------------------------------ |
| [`niri`](https://codeberg.org/BANanaD3V/niri-nix/)                                                           |
| [`org-freedesktop-FileManager1-common`](https://github.com/boydaihungst/org.freedesktop.FileManager1.common) |
| [`tack`](https://github.com/manic-systems/tack)                                                              |
| [`xwayland-satellite`](https://codeberg.org/BANanaD3V/niri-nix/)                                             |

### Espanso packages

Available only through `legacyPackages` under `espansoPackages` namespace.
All are pinned.

| Package                                                                         |
| ------------------------------------------------------------------------------- |
| [`actually-all-emojis-spaces`](https://github.com/jobiewong/espanso-emojis)     |
| [`greek-letters-improved`](https://github.com/jpmvferreira/espanso-mega-pack)   |
| [`lower-upper`](https://github.com/anthonygraignic/espanso-package-lower-upper) |
| [`math-symbols`](https://github.com/jpmvferreira/espanso-mega-pack)             |
| [`super-sub-scripts`](https://github.com/jpmvferreira/espanso-mega-pack)        |

### Fonts

Available only through `legacyPackages` under `fonts` namespace.
All are pinned.

| Package                                                                                      |
| -------------------------------------------------------------------------------------------- |
| [`Baloo-2`](https://github.com/google/fonts/tree/main/ofl/baloo2)                            |
| [`Baloo-Bhaina-2`](https://github.com/google/fonts/tree/main/ofl/baloobhaina2)               |
| [`Goeist`](https://github.com/shadcn-labs/goeist-font)                                       |
| [`Google-Sans-Flex`](https://github.com/google/fonts/tree/main/ofl/googlesansflex)           |
| [`HelveticaNeueCyr`](https://github.com/Vortriz/fonts)                                       |
| [`MicfongSansMath-Rounded`](https://github.com/pseudofractal/fonts)                          |
| [`National-Park`](https://github.com/google/fonts/tree/main/ofl/nationalpark)                |
| [`NotoSansMath-Rounded`](https://github.com/pseudofractal/fonts)                             |
| [`SFMono-Nerd-Font-Ligaturized`](https://github.com/shaunsingh/SFMono-Nerd-Font-Ligaturized) |
| [`Solway`](https://github.com/google/fonts/tree/main/ofl/solway)                             |
| [`XCharter-Math-Rounded`](https://github.com/pseudofractal/fonts)                            |

### Yazi plugins

Available only through `legacyPackages` under `yaziPlugins` namespace.
All are auto updated.

| Package                                                                           |
| --------------------------------------------------------------------------------- |
| [`bunny`](https://github.com/stelcodes/bunny.yazi)                                |
| [`custom-shell`](https://github.com/AnirudhG07/custom-shell.yazi)                 |
| [`enhance-piper`](https://github.com/boydaihungst/enhance-piper.yazi)             |
| [`file-extra-metadata`](https://github.com/boydaihungst/file-extra-metadata.yazi) |
| [`what-size`](https://github.com/pirafrank/what-size.yazi)                        |

### Zotero addons

Available only through `legacyPackages` under `zoteroAddons` namespace.
All are auto updated to their latest stable release.

| Package                                                                      |
| ---------------------------------------------------------------------------- |
| [`zotero-better-bibtex`](https://github.com/retorquere/zotero-better-bibtex) |
| [`zotero-scihub`](https://github.com/ethanwillis/zotero-scihub)              |
| [`zotero-scipdf`](https://github.com/syt2/zotero-scipdf)                     |
| [`zotlit`](https://github.com/aidenlx/zotlit)                                |
| [`zotmoov`](https://github.com/wileyyugioh/zotmoov)                          |

## Modules

- Zotero - `inputs.vpkgs.homeModules.zotero` ([source](/modules/home-manager/zotero.nix))

## Credits

Big thanks to the folks over at [manic-systems](https://github.com/manic-systems/) for creating tack and to NotAShelf for his tack-managed [nyxexprs](https://github.com/NotAShelf/nyxexprs), which I used as reference for migration to tack.
