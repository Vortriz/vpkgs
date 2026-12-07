#!/usr/bin/env fish

set -l repo_root (cd -- (dirname (status filename)); and pwd)
set -l unstable_dir "$repo_root/pkgs/vpkgsUnstable"

# Select list of packages from pkgs/by-name to update
set -l by_name_packages \
    doi2bib3 \
    fxcss

if not command -q nix-update
    echo "error: nix-update not found in PATH (try running inside 'nix develop')" >&2
    exit 1
end

if not test -d "$unstable_dir"
    echo "error: directory not found: $unstable_dir" >&2
    exit 1
end

cd "$repo_root"; or exit 1

set -l attrs
set -l pkg_dirs

for pkg_file in (find "$unstable_dir" -type f -name 'package.nix' | sort)
    set -l dir (dirname "$pkg_file")
    set -l rel (string replace "$unstable_dir/" "" -- "$dir" | string replace -a "/" ".")
    set -a attrs "vpkgsUnstable.$rel"
    set -a pkg_dirs "$dir"
end

for pkg in $by_name_packages
    set -l dir "$repo_root/pkgs/by-name/$pkg"
    if test -d "$dir"
        set -a attrs "$pkg"
        set -a pkg_dirs "$dir"
    else
        echo "warning: directory not found for $pkg: $dir" >&2
    end
end

if test (count $attrs) -eq 0
    echo "No packages to update"
    exit 0
end

set -l system (nix eval --impure --raw --expr 'builtins.currentSystem'); or exit 1
set -l failed

function uses_local_cargo_lock --argument-names dir
    set -l file "$dir/package.nix"
    test -f "$file"; and grep -qE 'importCargoLock|cargoLock' "$file"
end

for i in (seq (count $attrs))
    set -l attr $attrs[$i]
    set -l pkg_dir $pkg_dirs[$i]

    echo "==> Updating $attr"
    if not nix-update --flake --use-update-script "$attr" $argv
        echo "warning: failed to update $attr" >&2
        set -a failed "$attr"
        continue
    end

    if uses_local_cargo_lock "$pkg_dir"
        echo "==> Syncing Cargo.lock for $attr"
        if set -l src_path (nix build --no-link --print-out-paths ".#legacyPackages.$system.$attr.src")
            if test -f "$src_path/Cargo.lock"
                install -m644 "$src_path/Cargo.lock" "$pkg_dir/Cargo.lock"
            else
                echo "warning: $src_path/Cargo.lock not found for $attr" >&2
            end
        else
            echo "warning: failed to fetch src for $attr" >&2
            set -a failed "$attr"
        end
    end
end

if test (count $failed) -gt 0
    echo "" >&2
    echo "Failed to update:" >&2
    printf '  - %s\n' $failed >&2
    exit 1
end
