cask "notrino" do
  version "0.1.1"
  sha256 "6fd22380fe076b5f9c52c2bdc48cbf6b5652b9c65609bef76a201827372ae2f4"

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
