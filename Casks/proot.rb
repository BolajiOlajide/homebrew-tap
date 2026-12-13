cask "proot" do
  version "0.1.0"
  sha256 "f12199f892ec0bcb80846aed8aeaaf08ec7d00e19aa51dee767b9c0a98ccfb3a"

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
