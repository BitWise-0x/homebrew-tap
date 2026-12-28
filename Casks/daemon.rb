cask "daemon" do
  version "0.95.1"
  sha256 "ce8b4ed216f9a652276e00c78514f88b204f0592a3ee8f964e11cd67f1c31e8f"

  url "https://github.com/BitWise-co/daemon-releases/releases/download/v#{version}/Daemon-#{version}-universal.dmg",
      verified: "github.com/BitWise-co/daemon-releases/"
  name "Daemon"
  desc "Robot that lives on the edges of your screen"
  homepage "https://daemon.bitwise0x.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Daemon.app"

  zap trash: [
    "~/Library/Application Support/@daemon",
    "~/Library/Caches/@daemondesktop-updater",
    "~/Library/Preferences/com.bitwise0x.daemon.plist",
    "~/Library/Saved Application State/com.bitwise0x.daemon.savedState",
  ]
end
