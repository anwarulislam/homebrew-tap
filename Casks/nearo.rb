cask "nearo" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.3.1"
  sha256 arm:   "e9ac9a16a92515d30d67804362fe94e8b3b5ce2db9a3e78ba92208278fb3fe10",
         intel: "5827d73fdefcc8752f3d3cc95722ded419b7eea8a04de18224048788bf12e12e"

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
