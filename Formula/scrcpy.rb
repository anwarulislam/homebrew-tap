class Scrcpy < Formula
  desc "Mirror Android with optional in-window navigation buttons"
  homepage "https://github.com/anwarulislam/scrcpy"
  url "https://github.com/anwarulislam/scrcpy/releases/download/v5.1-nav.2/scrcpy-macos-arm64.tar.gz"
  version "5.1-nav.2"
  sha256 "a8993f2c1a05f3e6ce108564778b3febbcb246b82f96d1ceeb846f4ecef6ba39"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on "libusb"
  depends_on macos: :sequoia
  depends_on "sdl3"

  def install
    odie "This binary requires /opt/homebrew" unless HOMEBREW_PREFIX.to_s == "/opt/homebrew"

    libexec.install "scrcpy", "scrcpy-server", "scrcpy.png", "disconnected.png"
    bin.install_symlink libexec/"scrcpy"
    man1.install "scrcpy.1"
    zsh_completion.install "_scrcpy"
    bash_completion.install "scrcpy.bash" => "scrcpy"
  end

  def caveats
    <<~EOS
      Run scrcpy --navbar to show Recents, Home and Back.
      If adb is missing, run brew install --cask android-platform-tools.
    EOS
  end

  test do
    assert_match "--navbar", shell_output("#{bin}/scrcpy --help")
    assert_path_exists libexec/"scrcpy-server"
  end
end
