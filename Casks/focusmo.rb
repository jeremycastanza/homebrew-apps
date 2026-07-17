cask "focusmo" do
  version "7.15.0"
  sha256 "08181afba56e092d9c4061a3e0362754429e5c7954e16f46ef75322445c6e2c1"

  url "https://github.com/elesinn/focusmo-updates/releases/download/v#{version}/Focusmo_v#{version}.dmg",
      verified: "github.com/elesinn/focusmo-updates/"
  name "Focusmo"
  desc "Focus and productivity timer app"
  homepage "https://focusmo.app/"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Focusmo.app"

  zap trash: [
    "~/Library/Application Support/Focusmo",
    "~/Library/Caches/com.elesin.focusmode",
    "~/Library/Preferences/com.elesin.focusmode.plist",
    "~/Library/Saved Application State/com.elesin.focusmode.savedState",
  ]
end
