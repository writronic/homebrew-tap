cask "wherever" do
  version "0.1.0"
  sha256 "6150c7e7f0d3f01b03717c3f33c49e386b2e9346f22e74353cf35dbe9d2b9c4e"

  url "https://github.com/writronic/Wherever/releases/download/v#{version}/Wherever.dmg"
  name "Wherever"
  desc "Finds any file on the Mac instantly"
  homepage "https://github.com/writronic/Wherever"

  livecheck do
    url "https://raw.githubusercontent.com/writronic/Wherever/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Wherever.app"

  uninstall quit: ["com.writronic.wherever.helper", "com.writronic.wherever"]

  zap trash: [
    "~/.local/bin/wherever",
    "~/Library/Application Support/com.writronic.wherever",
    "~/Library/Caches/com.writronic.wherever",
    "~/Library/HTTPStorages/com.writronic.wherever",
    "~/Library/Preferences/com.writronic.wherever.helper.plist",
    "~/Library/Preferences/com.writronic.wherever.plist",
  ]
end
