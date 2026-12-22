cask "stella-game-center" do
  arch arm: "arm64", intel: "x64"

  version "1.19.2"
  sha256 arm:   "90f9bfd2f622a2e80084dac7b2d921de803895b8fe44ad323dd859bb4534b397",
         intel: "6bf1fff7991620ea35448c04ba03ca4aab29efb3592084e395fdbdd8cbe84fe3"

  url "https://github.com/lucadj77/stella/releases/download/v#{version}/Stella-#{version}-mac-#{arch}.dmg"
  name "Stella"
  name "Stella Game Center"
  desc "Create cards and other game components"
  homepage "https://stella.lucadj.eu"

  livecheck do
    url "https://github.com/lucadj77/stella"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Stella.app"

  zap trash: [
    "~/Library/Application Support/Stella",
    "~/Library/Caches/com.naibi.app*",
    "~/Library/Preferences/com.naibi.app.plist",
    "~/Library/Saved Application State/com.naibi.app.savedState",
  ]

  caveats <<~EOS
    Stella is not signed with an Apple Developer ID. The first time you open it,
    macOS blocks it: open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
