cask "daemon" do
  version "0.83.0"
  sha256 "abfdfa2587bb2162487e36a5c34ea09ffd0c84ce6afc9c362552b68087a5aab7"

  url "https://github.com/BitWise-co/daemon-releases/releases/download/v#{version}/Daemon-#{version}-universal.dmg",
      verified: "github.com/BitWise-co/daemon-releases/"
  name "Daemon"
  desc "Robot that lives on the edges of your screen. Talks, plays, has your back"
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
