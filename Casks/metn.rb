cask "metn" do
  version "1.4.2"
  sha256 "572862567c5961da095e1b7a8dbf52cf86446f9954d96abb1746530a1e4af25e"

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
