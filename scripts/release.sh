#!/bin/sh
# Makes the GitHub Release v<version> with the downloads (Windows, Linux or both), or finishes one a failed
# run left.
#   release.sh <version> <folder with the downloads and SHA256SUMS.txt> <commit to tag>
# A published release is never changed: other files need a new version. Needs `gh` and GH_TOKEN.
set -eu
version=$1
files=$2
tag=v$version
# The web build's sum is no use to someone who downloads from here.
sums=$(mktemp -d)
grep -E ' Deadtoll-(windows\.zip|linux\.tar\.gz)$' "$files/SHA256SUMS.txt" >"$sums/SHA256SUMS.txt"
downloads=$(cut -c67- "$sums/SHA256SUMS.txt")

# The page's buttons lead to the `latest` release: it must not lose a file that the present one has.
latest=--latest
for name in $(gh release view --json assets --jq '.assets[].name' 2>/dev/null || true); do
  case $name in
    Deadtoll-*) echo "$downloads" | grep -qxF "$name" || latest=--latest=false ;;
  esac
done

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
  notes="Unzip or unpack the whole folder and run the program in it: see the README.

* \`Deadtoll-windows.zip\`: Windows 10/11, 64-bit. Not code-signed, so Windows may say it \"protected your PC\".
* \`Deadtoll-linux.tar.gz\`: Linux x86_64 with glibc 2.31 or newer, and Vulkan.

\`\`\`
$(cat "$sums/SHA256SUMS.txt")
\`\`\`"
  gh release create "$tag" --draft --target "$3" --title "Deadtoll $version" --notes "$notes"
fi
for name in $downloads; do
  gh release upload "$tag" "$files/$name" --clobber
done
gh release upload "$tag" "$sums/SHA256SUMS.txt" --clobber
gh release edit "$tag" --draft=false "$latest"
