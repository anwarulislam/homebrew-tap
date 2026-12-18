cask "nearo" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.3.2"
  sha256 arm:   "f6b00fe0784dc47eb375f01ecb822153a5b2b08ab4b4034a333ba8268108fb6a",
         intel: "3e98fc08c90b211edc590df1e95c77e8e1e77bc70ab52a5ff305a32225cdf6f5"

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
