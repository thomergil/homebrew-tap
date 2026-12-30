cask "cannonball" do
  version "0.1.8"
  sha256 "65be2e9a35d4e669b4b46cdf844f3d303f90c4d3a6590f2c986f2c6297f5f00e"

  url "https://github.com/thomergil/cannonball/releases/download/v#{version}/Cannonball-#{version}.dmg"
  name "Cannonball"
  desc "Receives photos from Canon EOS cameras over Wi-Fi"
  homepage "https://github.com/thomergil/cannonball"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cannonball.app"

  uninstall quit: "com.thomergil.cannonball"

  zap trash: [
    "~/.config/cannonball",
    "~/.local/state/cannonball",
    "~/Library/Logs/cannonball.log",
  ]
end
