cask "nearo" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.1"
  sha256 arm:   "44e1bbb47b1ff7d0757673a6f766f9a98662bea2ef55a3e01d157e58a92619d1",
         intel: "969dce669b20fbdaa7bd3e5f9a0a4be081376b415a71f0cd250ae22991f8ef24"

  url "https://github.com/anwarulislam/nearo/releases/download/v#{version}/Nearo-#{arch}.dmg"
  name "Nearo"
  desc "Connect an Android phone to a Mac over Wi-Fi"
  homepage "https://anwar.bd/nearo/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Nearo.app"

  caveats <<~EOS
    If macOS blocks the first launch, see https://anwar.bd/nearo/#first-launch
  EOS
end
