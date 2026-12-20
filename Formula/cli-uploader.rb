class CliUploader < Formula
  desc "Upload and schedule YouTube videos and Shorts from the terminal"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.tar.gz"
      sha256 "3d42c1c9d8f39acf5faf0c5496bf57f50f37949a1287fcaf0a3213c2d04b4751"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.tar.gz"
      sha256 "4b4482f4311fda205c8c6d4f6a4e3e46a5848ffdefd9c2680920aba38d022ce5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.tar.gz"
      sha256 "c35afb888e637c02c07ff54065df14715f54f04e7d61169651f55fe6497fef4d"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.tar.gz"
      sha256 "82d7b1887883fe4b99d4729733fcd587d23a2a73db782f329baafe38c568b307"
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
