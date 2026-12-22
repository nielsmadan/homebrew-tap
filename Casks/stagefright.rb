cask "stagefright" do
  version "0.1.1"
  sha256 "87f38c0411406e31b60dc531383daeaa09b864bcecc608f495be61ce42229bce"

  url "https://github.com/nielsmadan/stagefright/releases/download/v#{version}/Stagefright.dmg"
  name "Stagefright"
  desc "Local review inbox for coding-agent commands that need credentials"
  homepage "https://github.com/nielsmadan/stagefright"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Stagefright.app"
  binary "#{appdir}/Stagefright.app/Contents/Helpers/stagefright"

  uninstall quit: "com.nielsmadan.stagefright"

  zap trash: [
    "~/Library/Application Support/Stagefright",
    "~/Library/Caches/com.nielsmadan.stagefright",
    "~/Library/HTTPStorages/com.nielsmadan.stagefright",
    "~/Library/Preferences/com.nielsmadan.stagefright.plist",
  ]
end
