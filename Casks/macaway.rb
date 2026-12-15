cask "macaway" do
  version "1.4.1"
  sha256 "258678ac43ed9384976781e4a8b2ac72b60218def275b1a341a13111829785d4"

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
