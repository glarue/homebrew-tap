cask "notrino" do
  version "0.1.0"
  sha256 "bd3e22b7b93ad16ca5407dd2ea35a2d2c82dd5a343d2feef94314f3a07522fbe"

  url "https://github.com/glarue/notrino/releases/download/v#{version}/Notrino-#{version}.dmg"
  name "Nōtrino"
  desc "Menu-bar notes with a global hotkey, kept as Markdown"
  homepage "https://github.com/glarue/notrino"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Nōtrino.app"

  uninstall quit: "dev.notrino.app"

  zap trash: [
    "~/Library/Application Support/Notrino",
    "~/Library/Caches/Notrino",
    "~/Library/Caches/velopack/Notrino",
    "~/Library/Logs/Notrino",
    "~/Library/Preferences/dev.notrino.app.plist",
  ]
end
