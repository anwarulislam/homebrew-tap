class ScrcpyNav < Formula
  desc "Mirror Android with optional in-window navigation buttons"
  homepage "https://github.com/anwarulislam/scrcpy"
  url "https://github.com/anwarulislam/scrcpy/releases/download/v5.1-nav.1/scrcpy-nav-macos-arm64.tar.gz"
  version "5.1-nav.1"
  sha256 "83e1cb4c3fa595f87eff296115c492eec4a975d3ed2ada6b3236831b465cbe54"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on "libusb"
  depends_on macos: :sequoia
  depends_on "sdl3"

  def install
    odie "This binary requires /opt/homebrew" unless HOMEBREW_PREFIX.to_s == "/opt/homebrew"

    libexec.install "scrcpy-nav", "scrcpy-server", "scrcpy.png", "disconnected.png"
    bin.install_symlink libexec/"scrcpy-nav"
  end

  def caveats
    <<~EOS
      Run scrcpy-nav --navigation-bar to show Recents, Home and Back.
      If adb is missing, run brew install --cask android-platform-tools.
    EOS
  end

  test do
    assert_match "--navigation-bar", shell_output("#{bin}/scrcpy-nav --help")
    assert_path_exists libexec/"scrcpy-server"
  end
end
