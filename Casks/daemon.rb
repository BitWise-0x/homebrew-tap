cask "daemon" do
  version "0.97.2"
  sha256 "1ff755b45c57119eecb8dd6f5d5ab440074f9703f906d01caef7149dcaddff74"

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
