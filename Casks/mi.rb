cask "mi" do
  version "0.0.31"
  sha256 "4b9ea978840f150eeb13fad736a3a0339a3c083e03c14ad4c3b4c8d9ba3bdd06"

  url "https://github.com/orbty-ai/os-app-releases/releases/download/v#{version}/Mi_#{version}_aarch64.dmg",
      verified: "github.com/orbty-ai/os-app-releases/"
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
