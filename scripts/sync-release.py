"""Update the cask's pinned version and digests from GitHub release metadata."""

import json
from pathlib import Path
import re
import sys


release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    sys.exit(f"Expected a stable Nearo release, got {tag!r}")

assets = {asset["name"]: asset for asset in release["assets"]}


def checksum(name):
    asset = assets[name]
    digest = asset.get("digest") or ""
    if asset["state"] != "uploaded" or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
        sys.exit(f"Missing SHA-256 for {name}")
    return digest.removeprefix("sha256:")


arm = checksum("Nearo-AppleSilicon.dmg")
intel = checksum("Nearo-Intel.dmg")
cask = Path(__file__).resolve().parents[1] / "Casks/nearo.rb"
updated, count = re.subn(
    r'^  version "[^"]+"\n  sha256 arm: +"[0-9a-f]{64}",\n +intel: "[0-9a-f]{64}"$',
    f'  version "{tag[1:]}"\n  sha256 arm:   "{arm}",\n         intel: "{intel}"',
    cask.read_text(),
    flags=re.MULTILINE,
)
if count != 1:
    sys.exit("Expected one version and checksum block in the Nearo cask")
cask.write_text(updated)
