cask "stella-game-center" do
  arch arm: "arm64", intel: "x64"

  version "1.20.0"
  sha256 arm:   "67cbc41e0228ec6bdcb3ca230673cf833e73c372bacb87c694ad36b7ce4209be",
         intel: "f5f457fdc4caf6fb10db57c8196fc31a833e6bdb9f5a1d24534767a880a29ac3"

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
