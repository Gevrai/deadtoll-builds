#!/bin/sh
# No dead download buttons: one whose file the latest release lacks leads to the list of releases instead.
#   links.sh <page.html>        Needs `gh` and GH_TOKEN.
set -eu
page=$1
have=$(gh release view --json assets --jq '.assets[].name' 2>/dev/null || true)
for name in Deadtoll-windows.zip Deadtoll-linux.tar.gz; do
  echo "$have" | grep -qxF "$name" || sed -i "s|releases/latest/download/$name\"|releases\"|g" "$page"
done
