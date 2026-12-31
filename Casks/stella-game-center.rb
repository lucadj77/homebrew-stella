cask "stella-game-center" do
  arch arm: "arm64", intel: "x64"

  version "1.22.2"
  sha256 arm:   "f74f6bd84752a623e0b678f32b7ec46ea4c781e7c564e00b6afe0e2dafa2795f",
         intel: "5fdf597032a9986742366a9560e9d938894a3a95afb148a0abd3d8c8dd9e2a4f"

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
