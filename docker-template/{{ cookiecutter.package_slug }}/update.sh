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

./versions.sh "$@"
./apply-templates.sh "$@"
