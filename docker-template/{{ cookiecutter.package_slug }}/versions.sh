#!/usr/bin/env bash
if ((BASH_VERSINFO[0] < 3))
then
    echo "This script requires Bash version 3 or newer."
    exit 1
fi
set -Eeuo pipefail
shopt -s nullglob

# Explicitly operate in same directory as this script.
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

# When bootstrapping, create a directory for each desired version by
# major/minor version (e.g., `5.3`) or branch name (e.g., `develop`),
# and then run this script with no arguments.  On subsequent runs,
# optionally list the major/minor versions to track on the command
# line.
versions=( "$@" )
if [ ${{ "{#" }}versions[@]} -eq 0 ]; then
    versions=( */ )
    json='{}'
else
    json="$(< versions.json)"
fi
versions=( "${versions[@]%/}" )

# Track the latest point release for each major/minor version.
repo="{{ cookiecutter.source_url }}.git"
for version in "${versions[@]}"; do
    export version

    # Find the latest point release for this version.  Assumes SemVer
    # tags formatted like "X.Y.Z" or "vX.Y.Z".
    possibles=()
    while IFS='' read -r line; do possibles+=("$line"); done < <(
        git ls-remote --tags --refs "$repo" \
            "refs/tags/${version}.*" "refs/tags/v${version}.*" \
            | grep -oE 'refs/tags/v?([0-9]+\.[0-9]+\.[0-9]+)$' \
            | sed -E 's!^.*refs/tags/v?!!' \
            | sort -ruV
    )

    # No point releases?  Maybe this is a feature branch.
    if [ ${{ "{#" }}possibles[@]} -eq 0 ]; then
        full_version="$(
            git ls-remote --branches "$repo" "refs/heads/${version}" \
                | awk '{print $1}'
        )"
        echo "$version: $full_version ($repo)"
    else
        full_version="${possibles[0]}"
        echo "$version: $full_version"
    fi
    export full_version

    # Pin to this point release or commit ID.
    json="$(jq <<<"$json" -c '.[env.version] = {
        version: env.full_version
    }')"
done
jq <<<"$json" -S . > versions.json
