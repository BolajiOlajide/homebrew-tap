cask "proot" do
  version "0.0.4"
  sha256 "bf2640a60f39851648779b2ae061916a704813c46c31262599977b174ee3769d"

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
