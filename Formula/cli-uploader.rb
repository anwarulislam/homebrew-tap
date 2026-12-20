class CliUploader < Formula
  desc "Upload and schedule YouTube videos and Shorts from the terminal"
  homepage "https://anwar.bd/cli-uploader/"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-arm64.tar.gz"
      sha256 "27e6393cee23d57e8b90bc6b4d0da66f2c492aebccef7c3c739b1fde40e3359b"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-darwin-amd64.tar.gz"
      sha256 "c0ef5086976ae3be9be85c6f41fe54c88cbca56c7df884cb14518d4e670b19ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-arm64.tar.gz"
      sha256 "c047607e7521ddc13df67ca200b3a49abd07da6b4181252683891588568339b4"
    end

    on_intel do
      url "https://github.com/anwarulislam/cli-uploader/releases/download/v#{version}/cli-uploader-linux-amd64.tar.gz"
      sha256 "78be7151a3171e7cdfa9437992efc4d4475588a32d76979e7a67e43fcbd9cede"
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
