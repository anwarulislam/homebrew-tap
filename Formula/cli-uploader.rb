class CliUploader < Formula
  desc "Upload to YouTube, Facebook Pages, Instagram Reels and TikTok drafts"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.tar.gz"
      sha256 "a80bd7b7a29c3d0d5d66d185638c37a196431c5a220fe8951c16845e87b1388c"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.tar.gz"
      sha256 "be4b0840680ab79780a9a675a36558fa88f4f73af9a96f8b56ecdb9bfaae54a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.tar.gz"
      sha256 "02f11144b93a7e0e5ca2a50fe3141a040744c8322dbaaa883c8b31cf2f890c07"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.tar.gz"
      sha256 "1abaff52c6df5a778cc3c206436081de656ae1dddfff52f3999c27eb9f6be9a1"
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
