cask "dusontab" do
  version "1.8.1"
  sha256 "7bc9f23fd0b8dfcba3cec2bddb4492d0e038c9ae5be1d5d858b1aa8b51aaa52a"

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
