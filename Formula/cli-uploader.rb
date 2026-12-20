class CliUploader < Formula
  desc "Upload and schedule YouTube videos and Shorts from the terminal"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.tar.gz"
      sha256 "25add0797936f97982a527aff670adc26fbb9d6c3ad7d66360b0ba7ac25e5803"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.tar.gz"
      sha256 "a786249fa46bfd75bd95572fb42e6e362f5472e5f8d94bd0f0a9a12ec0a1c241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.tar.gz"
      sha256 "abcfca48b25594a9d97a9373f8176a6098d17371cf3e9ecfe9daa0e348e1d874"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.tar.gz"
      sha256 "95eb8e1e3c6de0d3ddc577f798b804d654a2310eaca54dcdb9c6432d318866e7"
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
