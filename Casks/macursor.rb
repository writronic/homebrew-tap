cask "macursor" do
  version "3.0.0"
  sha256 "d716143e9c12ac2e17cb6b99196dc902b3a0ee7c29f3d14a358f645dcb6754b4"

  url "https://github.com/writronic/MaCursor/releases/download/v#{version}/MaCursor.dmg"
  name "MaCursor"
  desc "Custom cursor themes"
  homepage "https://github.com/writronic/MaCursor"

  livecheck do
    url "https://raw.githubusercontent.com/writronic/macursor/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "MaCursor.app"

  uninstall quit: [
    "com.writronic.macursor",
    "com.writronic.macursor.helper",
  ]

  zap trash: [
    "~/Library/Application Scripts/com.writronic.macursor.finder",
    "~/Library/Application Scripts/SP495GG2KZ.com.writronic.macursor",
    "~/Library/Application Support/MaCursor",
    "~/Library/Caches/com.writronic.macursor",
    "~/Library/Containers/com.writronic.macursor.finder",
    "~/Library/Group Containers/SP495GG2KZ.com.writronic.macursor",
    "~/Library/HTTPStorages/com.writronic.macursor",
    "~/Library/Preferences/ByHost/com.writronic.MaCursor.*.plist",
    "~/Library/Preferences/com.writronic.macursor.helper.plist",
    "~/Library/Preferences/com.writronic.macursor.plist",
  ]
end
