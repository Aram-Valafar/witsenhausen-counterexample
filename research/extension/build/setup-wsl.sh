#!/usr/bin/env bash
# Create a Lake workspace on the Linux filesystem that compiles the proof
# sources in place through symlinks:
#   link/      -> research/lean            (LinkA library)
#   anchor/    -> research/extension/lean  (Anchor modules, flat names)
#   discharge/ -> research/extension/discharge (proofs of numerical premises)
# Usage: setup-wsl.sh [build-dir]   then: cd build-dir && lake build
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
ext=$(cd "$here/.." && pwd)
research=$(cd "$ext/.." && pwd)
dir=${1:-$HOME/wits-build}
mkdir -p "$dir"
ln -sfn "$research/lean" "$dir/link"
ln -sfn "$ext/lean" "$dir/anchor"
ln -sfn "$ext/discharge" "$dir/discharge"
cp "$research/lean/lean-toolchain" "$dir/lean-toolchain"
sed 's/"name": "wits_link_a"/"name": "witsenhausen"/' "$research/lean/lake-manifest.json" > "$dir/lake-manifest.json"

# AnchorAudit imports the whole project and walks every theorem; keep it
# out of the default target.
modules=$(cd "$ext/lean" && ls *.lean | sed 's/\.lean$//' | grep -vx AnchorAudit | sort)
{
    echo 'name = "witsenhausen"'
    echo 'defaultTargets = ["Anchor", "Discharge"]'
    echo
    echo '[[require]]'
    echo 'name = "mathlib"'
    echo 'scope = "leanprover-community"'
    echo 'rev = "v4.24.0"'
    echo
    echo '[[lean_lib]]'
    echo 'name = "LinkA"'
    echo 'srcDir = "link"'
    echo
    echo '[[lean_lib]]'
    echo 'name = "Anchor"'
    echo 'srcDir = "anchor"'
    printf 'roots = ['
    printf '"%s", ' $modules | sed 's/, $//'
    echo ']'
    echo
    echo '[[lean_lib]]'
    echo 'name = "AnchorAuditLib"'
    echo 'srcDir = "anchor"'
    echo 'roots = ["AnchorAudit"]'
    echo
    echo '[[lean_lib]]'
    echo 'name = "Discharge"'
    echo 'srcDir = "discharge"'
    echo 'globs = ["Discharge", "Discharge.+"]'
} > "$dir/lakefile.toml"
echo "Workspace ready in $dir ($(echo $modules | wc -w) Anchor modules)"
