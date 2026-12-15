cask "dusontab" do
  version "1.8.0"
  sha256 "8df6b460b756608499c5799b251c988770ad5afcc37ef23e9c30d5bf7f95f70d"

  url "https://www.dusondream.com/downloads/dusontab/DusonTab-#{version}.dmg"
  name "DusonTab"
  desc "Window switcher: switch windows, not apps"
  homepage "https://www.dusondream.com/dusontab-en"

  livecheck do
    url "https://www.dusondream.com/downloads/dusontab/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "DusonTab.app"

  zap trash: [
    "~/Library/Application Support/DusonTab",
    "~/Library/Preferences/com.dusondream.DusonTab.plist",
  ]
end
