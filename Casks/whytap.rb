cask "whytap" do
  version "2.2.35"
  sha256 "3555d18782bee8553b86e653a01b46c4128579ac8cfc96b0d684ab7bce8bf451"

  url "https://github.com/AbsoluteMode/whytap/releases/download/v#{version}/Whytap-latest.dmg"
  name "Whytap"
  desc "Voice dictation, meeting notes and AI agent in the notch, with your own keys"
  homepage "https://whytap.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Whytap.app"

  zap trash: [
    "~/Library/Application Support/com.rootwise.sidekey",
    "~/Library/Application Support/Sidekey",
    "~/Library/Application Support/Whytap",
    "~/Library/Application Support/whytap",
    "~/Library/Caches/com.rootwise.sidekey",
    "~/Library/Caches/whytap",
    "~/Library/HTTPStorages/com.rootwise.sidekey",
    "~/Library/HTTPStorages/com.rootwise.sidekey.binarycookies",
    "~/Library/Preferences/com.rootwise.sidekey.plist",
    "~/Library/Saved Application State/com.rootwise.sidekey.savedState",
    "~/Library/WebKit/com.rootwise.sidekey",
  ]
end
