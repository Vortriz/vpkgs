#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
unstable_dir="$repo_root/pkgs/vpkgsUnstable"

# Select list of packages from pkgs/by-name to update
by_name_packages=(
    "doi2bib3"
)

if ! command -v nix-update >/dev/null 2>&1; then
    echo "error: nix-update not found in PATH (try running inside 'nix develop')" >&2
    exit 1
fi

if [[ ! -d "$unstable_dir" ]]; then
    echo "error: directory not found: $unstable_dir" >&2
    exit 1
fi

cd "$repo_root"

mapfile -t unstable_packages < <(
    find "$unstable_dir" -type f \( -name 'package.nix' -o -name 'default.nix' \) -printf '%h\n' \
        | sed "s|^$unstable_dir/||" \
        | tr '/' '.' \
        | sort -u
)

attrs=()
for pkg in "${unstable_packages[@]}"; do
    attrs+=("vpkgsUnstable.$pkg")
done
for pkg in "${by_name_packages[@]}"; do
    attrs+=("$pkg")
done

if [[ ${#attrs[@]} -eq 0 ]]; then
    echo "No packages to update"
    exit 0
fi

failed=()

for attr in "${attrs[@]}"; do
    echo "==> Updating $attr"
    if ! nix-update --flake --use-update-script "$attr" "$@"; then
        echo "warning: failed to update $attr" >&2
        failed+=("$attr")
    fi
done

if [[ ${#failed[@]} -gt 0 ]]; then
    echo "" >&2
    echo "Failed to update:" >&2
    printf '  - %s\n' "${failed[@]}" >&2
    exit 1
fi
