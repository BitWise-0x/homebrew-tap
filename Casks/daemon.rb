cask "daemon" do
  version "0.98.0"
  sha256 "ca66aa5a2b3d1f178d829ddbb241070918584dc0d5cda5613124015671542df8"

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
