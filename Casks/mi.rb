cask "mi" do
  version "0.0.31"
  sha256 "c533a854a09404e3a47fe8121b8b393e74588a6dacac2e2c40702ae44ad13f7f"

  url "https://github.com/orbty-network/os-orbty-mi-releases/releases/download/v#{version}/Mi_universal.dmg",
      verified: "github.com/orbty-network/os-orbty-mi-releases/"
  name "Mi"
  desc "AI assistant for meeting notes, dictation, and agent work"
  homepage "https://orbty.io/mi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mi.app"

  uninstall launchctl: "ai.hermes.gateway",
            quit:      "io.orbty.mi"

  zap trash: [
    "~/Library/Application Support/io.orbty.mi",
    "~/Library/Caches/io.orbty.mi",
    "~/Library/HTTPStorages/io.orbty.mi",
    "~/Library/Preferences/io.orbty.mi.plist",
    "~/Library/Saved Application State/io.orbty.mi.savedState",
    "~/Library/WebKit/io.orbty.mi",
  ]
end
