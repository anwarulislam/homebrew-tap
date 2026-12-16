class Scrcpy < Formula
  desc "Display and control your Android device"
  homepage "https://github.com/anwarulislam/scrcpy"
  url "https://github.com/anwarulislam/scrcpy/releases/download/v5.1/scrcpy-macos-aarch64-v5.1.tar.gz"
  version "5.1"
  sha256 "5ccb2ecb900cc450a20dec05374ebac79fcdbb054ffb1ed2222731cf92bd32ca"
  license "Apache-2.0"
  # The previous fork release used a suffix that sorts above 5.1.
  version_scheme 1

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on "libusb"
  depends_on macos: :sequoia
  depends_on "sdl3"

  def install
    odie "This build requires /opt/homebrew" unless HOMEBREW_PREFIX.to_s == "/opt/homebrew"

    # Staged with Meson using the standard Homebrew prefix and prebuilt server.
    prefix.install "bin", "share"
  end

  def caveats
    <<~EOS
      At runtime, adb must be accessible from your PATH.
      You can install it with brew install --cask android-platform-tools.
    EOS
  end

  test do
    assert_match "--navbar", shell_output("#{bin}/scrcpy --help")
    assert_path_exists share/"scrcpy/scrcpy-server"
    assert_path_exists share/"icons/hicolor/256x256/apps/scrcpy.png"

    # Check PATH lookup without ADB or an Android device.
    (testpath/"adb").write <<~SH
      #!/bin/sh
      echo "$@" >> "#{testpath}/adb.log"
      if [ "$1" = "devices" ]; then
        echo "List of devices attached"
        echo "test-device  device product:test model:test device:test transport_id:1"
      fi
      if [ "$3" = "reverse" ]; then
        exit 42
      fi
    SH
    (testpath/"adb").chmod 0755
    ENV.delete "ADB"
    ENV.delete "SCRCPY_SERVER_PATH"
    ENV.prepend_path "PATH", testpath
    shell_output("#{bin}/scrcpy --no-window --record=file.mp4 -p 1337 2>&1", 1)
    log = (testpath/"adb.log").read
    assert_match "start-server", log
    assert_match "push #{share}/scrcpy/scrcpy-server", log
    assert_match "tcp:1337", log
  end
end
