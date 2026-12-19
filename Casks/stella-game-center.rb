cask "stella-game-center" do
  arch arm: "arm64", intel: "x64"

  version "1.19.0"
  sha256 arm:   "57d55fa40ce5da5008c4af0e13d8daa6efa227388e2556ad12a09345036cea4d",
         intel: "51a18d2d83c473049f648fabaa031075a35b3bb1b660f52cb0c2a2e72aacf762"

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
