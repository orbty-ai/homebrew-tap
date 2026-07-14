cask "orbty-mi" do
  version "0.0.31"
  sha256 "c533a854a09404e3a47fe8121b8b393e74588a6dacac2e2c40702ae44ad13f7f"

  url "https://github.com/open-software-network/os-orbty-mi-releases/releases/download/v#{version}/Orbty-mi_universal.dmg",
      verified: "github.com/open-software-network/os-orbty-mi-releases/"
  name "Orbty-mi"
  desc "AI assistant for meeting notes, dictation, and agent work"
  homepage "https://opensoftware.co/orbty-mi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Orbty-mi.app"

  uninstall launchctl: "ai.hermes.gateway",
            quit:      "co.opensoftware.orbtymi"

  zap trash: [
    "~/Library/Application Support/co.opensoftware.orbtymi",
    "~/Library/Caches/co.opensoftware.orbtymi",
    "~/Library/HTTPStorages/co.opensoftware.orbtymi",
    "~/Library/Preferences/co.opensoftware.orbtymi.plist",
    "~/Library/Saved Application State/co.opensoftware.orbtymi.savedState",
    "~/Library/WebKit/co.opensoftware.orbtymi",
  ]
end
