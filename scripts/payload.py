#!/usr/bin/env python3
"""The files of one release as git can carry them: cut below GitHub's 100 MB limit, with checksums.

    payload.py split <payload-dir> <version> <file>...     (the private repo)
    payload.py join <payload-dir> <out-dir>                (the builds repo; prints version and what there is)

`join` takes only the file names below, checks every part and every whole file, and writes SHA256SUMS.txt
beside them.
"""
import hashlib
import json
import os
import re
import sys

PART = 45 * 1024 * 1024
NAMES = {"Deadtoll-windows.zip": "windows", "Deadtoll-linux.tar.gz": "linux", "Deadtoll-web.tar.gz": "web"}
VERSION = re.compile(r"[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z.]+)?")
# The private repo's inputs and this repo's scripts agree on it.


def check_version(version):
    if not isinstance(version, str) or not VERSION.fullmatch(version) or len(version) > 40:
        sys.exit(f"payload: bad version {version!r} (want e.g. 0.1.0 or 0.2.0-rc.1)")
    return version


def split(out, version, files, part=PART):
    check_version(version)
    os.makedirs(out)
    entries = []
    for path in files:
        name = os.path.basename(path)
        if name not in NAMES:
            sys.exit(f"payload: unexpected file {name}")
        whole, size, parts = hashlib.sha256(), 0, []
        with open(path, "rb") as f:
            while chunk := f.read(part):
                with open(os.path.join(out, f"{name}.part{len(parts):03}"), "wb") as piece:
                    piece.write(chunk)
                whole.update(chunk)
                size += len(chunk)
                parts.append(hashlib.sha256(chunk).hexdigest())
        if not parts:
            sys.exit(f"payload: {name} is empty")
        entries.append({"name": name, "size": size, "sha256": whole.hexdigest(), "parts": parts})
    if not entries:
        sys.exit("payload: nothing to send")
    with open(os.path.join(out, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"version": version, "files": entries}, f, indent=1)


def join(payload, out):
    with open(os.path.join(payload, "manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)
    version = check_version(manifest.get("version"))
    os.makedirs(out, exist_ok=True)
    sums, have = [], set()
    for entry in manifest["files"]:
        name = entry["name"]
        if name not in NAMES or name in have:
            sys.exit(f"payload: unexpected file {name!r}")
        whole, size = hashlib.sha256(), 0
        with open(os.path.join(out, name), "wb") as joined:
            for i, want in enumerate(entry["parts"]):
                path = os.path.join(payload, f"{name}.part{i:03}")
                if os.path.islink(path) or not os.path.isfile(path):
                    sys.exit(f"payload: part {i} of {name} is missing")
                with open(path, "rb") as piece:
                    chunk = piece.read()
                if hashlib.sha256(chunk).hexdigest() != want:
                    sys.exit(f"payload: part {i} of {name} has a wrong checksum")
                joined.write(chunk)
                whole.update(chunk)
                size += len(chunk)
        if size != entry["size"] or whole.hexdigest() != entry["sha256"]:
            sys.exit(f"payload: {name} has a wrong size or checksum")
        have.add(name)
        sums.append(f"{entry['sha256']}  {name}\n")
    if not have:
        sys.exit("payload: nothing to publish")
    with open(os.path.join(out, "SHA256SUMS.txt"), "w", encoding="utf-8") as f:
        f.writelines(sums)
    print(f"version={version}")
    for name, key in NAMES.items():
        print(f"{key}={'true' if name in have else 'false'}")


def main(argv):
    if len(argv) >= 4 and argv[0] == "split":
        split(argv[1], argv[2], argv[3:])
    elif len(argv) == 3 and argv[0] == "join":
        join(argv[1], argv[2])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
