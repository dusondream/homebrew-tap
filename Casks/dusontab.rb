cask "dusontab" do
  version "1.6.2"
  sha256 "a01b1f4d3287f002124948ad33befe6b361b5d7b0358ba033b5a3b6e27e2a994"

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
