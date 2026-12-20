class CliUploader < Formula
  desc "Upload and schedule YouTube videos and Shorts from the terminal"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.zip"
      sha256 "c7866aaf34a77c90e9c160ace3c819b77f9247600199744fac54ac71448d1756"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.zip"
      sha256 "b2489c2d7da4e9eb0a6c1657df3a1e677f37daeef0c5b85a489b0cf741b7d10c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.zip"
      sha256 "9bf900789f3a9968d966dc5ef641ba48aea8b8da679da4a2f029b09ab51c2869"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.zip"
      sha256 "a487f2aaec53597cba4958e89f9982703e076537fe2d42d2e73fa31ec20ef1a9"
    end
  end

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
