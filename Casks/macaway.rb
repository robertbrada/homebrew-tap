cask "macaway" do
  version "1.5.0"
  sha256 "9161d4e548763ddbdbe41abc900cdf97bddabf27eb14ea2937ace4ca034aadb0"

  url "https://github.com/robertbrada/macaway-releases/releases/download/archives/MacAway-#{version}.zip"
  name "MacAway"
  desc "Lock the screen when your iPhone or Apple Watch moves away"
  homepage "https://macaway.app/"

  livecheck do
    url "https://macaway.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "MacAway.app"

  uninstall quit: "app.macaway.mac"

  zap trash: [
    "~/Library/Caches/app.macaway.mac",
    "~/Library/HTTPStorages/app.macaway.mac",
    "~/Library/Preferences/app.macaway.mac.plist",
    "~/Library/WebKit/app.macaway.mac",
  ]
end
