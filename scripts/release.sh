#!/bin/sh
# Makes the GitHub Release v<version> with the Windows zip, or finishes one a failed run left.
#   release.sh <version> <folder with Deadtoll-windows.zip and SHA256SUMS.txt> <commit to tag>
# A published release is never changed: other files need a new version. Needs `gh` and GH_TOKEN.
set -eu
version=$1
files=$2
tag=v$version
# The web build's sum is no use to someone who downloads from here.
sums=$(mktemp -d)
grep ' Deadtoll-windows\.zip$' "$files/SHA256SUMS.txt" >"$sums/SHA256SUMS.txt"

if draft=$(gh release view "$tag" --json isDraft --jq .isDraft 2>/dev/null); then
  if [ "$draft" = false ]; then
    old=$(mktemp -d)
    gh release download "$tag" --pattern SHA256SUMS.txt --dir "$old"
    if cmp -s "$old/SHA256SUMS.txt" "$sums/SHA256SUMS.txt"; then
      echo "release $tag is already published with these files"
      exit 0
    fi
    echo "release $tag is already published with other files: use a new version" >&2
    exit 1
  fi
else
  notes="Windows 10/11, 64-bit. Unzip and run Deadtoll.exe.

The program is not code-signed, so Windows may say it \"protected your PC\": see the README.

\`\`\`
$(cat "$sums/SHA256SUMS.txt")
\`\`\`"
  gh release create "$tag" --draft --target "$3" --title "Deadtoll $version" --notes "$notes"
fi
gh release upload "$tag" "$files/Deadtoll-windows.zip" "$sums/SHA256SUMS.txt" --clobber
gh release edit "$tag" --draft=false --latest
