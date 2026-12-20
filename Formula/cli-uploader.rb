class CliUploader < Formula
  desc "Publish videos to YouTube, Facebook Pages and Instagram Reels"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.tar.gz"
      sha256 "c15c14ddd63025b46dab2dd6cda19d59bf927cb94c65502be41549c9e637abb6"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.tar.gz"
      sha256 "506047c6c5388b009d264048ecf830a4fcc38ae54d776cb2d9dd1b1c5b24391f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.tar.gz"
      sha256 "79876a0a2e6c429be7abfce35e4d696c22216015aeb9ffb1c7f4033899102ea0"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.tar.gz"
      sha256 "c72be55392bb9cc07edf44464b6ee9de2ae5a0aede424ddad03e94d1619d7d0d"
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
