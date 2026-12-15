cask "vaquero" do
  version "0.34.1"
  sha256 "80b1cbf056a6fe8ec8e1d5c2c737ef8b6ece33da5ba2a51168e1e32a28ec129a"

  url "https://github.com/BitWise-0x/Vaquero/releases/download/v#{version}/Vaquero-#{version}-arm64.dmg"
  name "Vaquero"
  desc "Sorts photos and videos by the people in them, on device"
  homepage "https://github.com/BitWise-0x/Vaquero"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vaquero.app"

  zap trash: [
    "~/Library/Application Support/Vaquero",
    "~/Library/Logs/Vaquero",
    "~/Library/Preferences/com.bitwise.Vaquero.plist",
    "~/Library/Preferences/com.bitwise0x.vaquero.plist",
  ]
end
