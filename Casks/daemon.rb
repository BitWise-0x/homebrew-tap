cask "daemon" do
  version "0.90.2"
  sha256 "0628f99e29b855ff85dc2cd7ba30a421f42a3e7a1bc075c5ea9a4a30f01dc02d"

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
