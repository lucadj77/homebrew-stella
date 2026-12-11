cask "stella-game-center" do
  arch arm: "arm64", intel: "x64"

  version "1.16.0"
  sha256 arm:   "af8100c44ebb422e4d531ce782d3e5264556c1ea4edfc737e3341c1796dd3eba",
         intel: "1c4887af5575c74eb69501727c23c57fb89d32a08f5a8e9a38bf1ad2fb756a8f"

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
