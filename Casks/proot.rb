cask "proot" do
  version "0.0.6"
  sha256 "0473cdc3c289547f6b9dc73616e17694a084f8f2ae9e63af9f647040c64a4451"

  url "https://github.com/BolajiOlajide/proot-releases/releases/download/v#{version}/Proot-#{version}.dmg",
      verified: "github.com/BolajiOlajide/proot-releases/"
  name "Proot"
  desc "Menu bar dog that shows memory and disk use and clears what's safe"
  homepage "https://bolaji.de/proot"

  livecheck do
    url "https://github.com/BolajiOlajide/proot-releases/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  # Proot updates itself through Sparkle.
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Proot.app"

  zap trash: [
    "~/Library/Application Support/de.bolaji.proot",
    "~/Library/Caches/de.bolaji.proot",
    "~/Library/HTTPStorages/de.bolaji.proot",
    "~/Library/Preferences/de.bolaji.proot.plist",
  ]
end
