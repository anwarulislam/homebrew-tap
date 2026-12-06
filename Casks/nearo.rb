cask "nearo" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.2"
  sha256 arm:   "a67a4aa2a86105b8206a8eb5ad0652d67e4947cd461b46199efc4e861ff7ed8f",
         intel: "38e504ae5baf4ed611dc45bb68ebaa46632b88fc0866bfb8531e10c7871e47cf"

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
