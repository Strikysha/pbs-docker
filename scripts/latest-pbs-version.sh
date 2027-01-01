#!/usr/bin/env bash
set -euo pipefail

readonly PACKAGE_INDEX='https://download.proxmox.com/debian/pbs/dists/trixie/pbs-no-subscription/binary-amd64/Packages.gz'

version=$(
  curl --fail --silent --show-error --location --retry 3 --retry-all-errors "$PACKAGE_INDEX" |
    gzip --decompress |
    awk '
      /^Package: / { is_pbs = $2 == "proxmox-backup-server"; next }
      is_pbs && /^Version: / { print $2 }
    ' |
    sort --version-sort |
    tail --lines=1
)

if [[ ! "$version" =~ ^[0-9]+(\.[0-9]+)*-[0-9]+$ ]]; then
  echo 'Unable to determine the latest PBS package version' >&2
  exit 1
fi

printf '%s\n' "$version"
