cask "nearo" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.0"
  sha256 arm:   "8ba073875cb103c830993ce12883d1a39d8e43f47a92770ad0dd6cdf37f84cd4",
         intel: "9a3ced8b145f9f54153bf245e625d61145d0df41c12b33aaa7edaa349c45790a"

  url "https://github.com/anwarulislam/nearo/releases/download/v#{version}/Nearo-#{arch}.dmg",
      verified: "github.com/anwarulislam/nearo/"
  name "Nearo"
  desc "Connect an Android phone to a Mac over Wi-Fi"
  homepage "https://anwar.bd/nearo/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Nearo.app"

  caveats <<~EOS
    If macOS blocks the first launch, see https://anwar.bd/nearo/#first-launch
  EOS
end
