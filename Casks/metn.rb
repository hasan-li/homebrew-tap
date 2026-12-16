cask "metn" do
  version "1.4.1"
  sha256 "d2e350a090737165f1ae775bb64dfd5c9a8007377af06f469b7bd7d41c1e7bf7"

  url "https://github.com/hasan-li/metn-releases/releases/download/v#{version}/Metn-#{version}.dmg",
      verified: "github.com/hasan-li/metn-releases/"
  name "Metn"
  desc "Markdown editor for plain files in your folders"
  homepage "https://metn.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Metn.app"
  binary "#{appdir}/Metn.app/Contents/Resources/metn"

  zap trash: [
    "~/Library/Application Support/Metn",
    "~/Library/Caches/app.metn",
    "~/Library/HTTPStorages/app.metn",
    "~/Library/HTTPStorages/app.metn.binarycookies",
    "~/Library/Preferences/app.metn.plist",
    "~/Library/Saved Application State/app.metn.savedState",
    "~/Library/WebKit/app.metn",
  ]
end
