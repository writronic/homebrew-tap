cask "maclens" do
  version "0.1.0"
  sha256 "d644049f938f3dbc83205df14baf80a8b31d16b43dda51b8ab81c18c2967a194"

  url "https://github.com/writronic/MacLens/releases/download/v#{version}/MacLens.dmg"
  name "MacLens"
  desc "Views pictures, folders and videos"
  homepage "https://github.com/writronic/MacLens"

  livecheck do
    url "https://raw.githubusercontent.com/writronic/MacLens/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "MacLens.app"

  uninstall quit: "com.writronic.maclens"

  zap trash: [
    "~/Library/Application Scripts/com.writronic.maclens.preview",
    "~/Library/Application Scripts/com.writronic.maclens.thumbnail",
    "~/Library/Application Support/com.writronic.maclens",
    "~/Library/Application Support/MacLens",
    "~/Library/Caches/com.writronic.maclens",
    "~/Library/Containers/com.writronic.maclens.preview",
    "~/Library/Containers/com.writronic.maclens.thumbnail",
    "~/Library/HTTPStorages/com.writronic.maclens",
    "~/Library/Preferences/com.writronic.maclens.plist",
  ]
end
