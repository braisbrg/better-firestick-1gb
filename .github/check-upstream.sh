#!/usr/bin/env bash
# Prints one line per component whose newest stable upstream version differs from
# .github/upstream-versions.txt. Exit 0 always; empty output means everything is current.
# Needs gh (authenticated) and curl.
set -euo pipefail
cd "$(dirname "$0")"

newest() {
  if [ "$1" = wireguard-android ]; then
    curl -fsS https://download.wireguard.com/android-client/ \
      | grep -oE 'com\.wireguard\.android-[0-9.]+[0-9]\.apk' \
      | sed -E 's/com\.wireguard\.android-(.*)\.apk/\1/' | sort -uV | tail -1
  else
    # Newest tag without a suffix such as -beta.9; tags, not releases, because
    # TV Bro tagged v3.2.1 without making a release of it.
    gh api "repos/$1/tags?per_page=100" --jq '.[].name' | grep -v -- - | sort -V | tail -1
  fi
}

while read -r source ours; do
  case "$source" in ''|'#'*) continue ;; esac
  latest=$(newest "$source") || latest=""
  if [ -z "$latest" ]; then
    echo "- $source: could not read the newest version (we are on $ours)"
  elif [ "$latest" != "$ours" ]; then
    echo "- $source: $latest is out (we are on $ours)"
  fi
done < upstream-versions.txt
