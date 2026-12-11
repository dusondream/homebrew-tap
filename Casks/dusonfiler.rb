cask "dusonfiler" do
  version "1.1.1"
  sha256 "c91ed5de4d32983291e7a0f110139729fa5849f4387cf11dab53a98f56e8b1da"

  url "https://www.dusondream.com/downloads/dusonfiler/DusonFiler-#{version}.dmg"
  name "DusonFiler"
  desc "Windows Explorer-style dual-pane file manager"
  homepage "https://www.dusondream.com/dusonfiler"

  livecheck do
    url "https://www.dusondream.com/downloads/dusonfiler/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "DusonFiler.app"

  zap trash: [
    "~/Library/Application Support/DusonFiler",
    "~/Library/Preferences/com.dusondream.DusonFiler.plist",
  ]
end
