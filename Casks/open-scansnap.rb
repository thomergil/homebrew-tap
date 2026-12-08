cask "open-scansnap" do
  version "0.1.5"
  sha256 "ac91dd9752dd74d2e72a57290a18343f80446bc7acde7fe53acd9ab2c32d96cf"

  url "https://github.com/thomergil/open-scansnap/releases/download/v#{version}/OpenScanSnap-#{version}.dmg"
  name "Open ScanSnap"
  desc "Scans from a ScanSnap iX500 over Wi-Fi or USB, without ScanSnap Home"
  homepage "https://github.com/thomergil/open-scansnap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Open ScanSnap.app"

  uninstall quit: "com.thomergil.openscansnap"

  zap trash: [
    "~/.config/open-scansnap",
    "~/Library/Application Support/open-scansnap",
    "~/Library/Logs/open-scansnap",
    "~/Library/Preferences/com.thomergil.openscansnap.plist",
  ]
end
