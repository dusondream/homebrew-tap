cask "dusontab" do
  version "1.7.0"
  sha256 "4f4f887a4680ba3673f7d4eb031a909037e82a4b9ccb5b38658d5f61eca56749"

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
