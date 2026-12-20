"""Generate Homebrew and Scoop packages from the same stable GitHub release."""

import json
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parents[1]
release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
    sys.exit(f"Expected a stable cli-uploader release, got {tag!r}")

version = tag[1:]
base = "https://github.com/anwarulislam/cli-uploader/releases/download"
homepage = "https://anwar.bd/cli-uploader/"
assets = {asset["name"]: asset for asset in release["assets"]}


def package(platform, arch):
    ext = "zip" if platform == "windows" or tag == "v0.3.0" else "tar.gz"
    name = f"cli-uploader-{platform}-{arch}.{ext}"
    url = f"{base}/{tag}/{name}"
    asset = assets[name]
    digest = asset.get("digest") or ""
    if (asset["state"] != "uploaded" or asset["browser_download_url"] != url
            or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest)):
        sys.exit(f"Missing or invalid release asset for {name}")
    return {"url": url, "hash": digest.removeprefix("sha256:")}


formula = f'''class CliUploader < Formula
  desc "Upload and schedule YouTube videos and Shorts from the terminal"
  homepage "{homepage}"
  version "{version}"
'''
for os_name, platform in [("macos", "darwin"), ("linux", "linux")]:
    formula += f"\n  on_{os_name} do\n"
    for cpu, arch in [("arm", "arm64"), ("intel", "amd64")]:
        asset = package(platform, arch)
        formula_url = asset["url"].replace(f"/{tag}/", "/v#{version}/")
        formula += f'''    on_{cpu} do
      url "{formula_url}"
      sha256 "{asset['hash']}"
    end
'''
        if cpu == "arm":
            formula += "\n"
    formula += "  end\n"

formula += '''
  def install
    bin.install "cli-uploader"
    pkgshare.install "skills", "examples", "THIRD-PARTY.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cli-uploader --version")
    system bin/"cli-uploader", "skill", "install"
    assert_path_exists testpath/".agents/skills/cli-uploader/SKILL.md"
  end
end
'''

scoop = {
    "version": version,
    "description": "Upload and schedule YouTube videos and Shorts from the terminal",
    "homepage": homepage,
    "license": "Unknown",
    "architecture": {
        "64bit": package("windows", "amd64"),
        "arm64": package("windows", "arm64"),
    },
    "bin": "cli-uploader.exe",
}

(root / "Formula/cli-uploader.rb").write_text(formula)
(root / "bucket/cli-uploader.json").write_text(json.dumps(scoop, indent=4) + "\n")
