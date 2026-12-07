cask "proot" do
  version "0.0.3"
  sha256 "d9defdcceca8e0112e6d11eec00f8d36c9432fe76bf43204ead8e236a9114895"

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
