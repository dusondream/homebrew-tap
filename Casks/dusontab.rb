cask "dusontab" do
  version "1.9.0"
  sha256 "e47dfddf7ff6b26e6311a132c3ad64bc426820e1fd195a91b7e3ba3f0d416864"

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
