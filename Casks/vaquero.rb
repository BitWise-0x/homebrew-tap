cask "vaquero" do
  version "0.40.4"
  sha256 "2a1f61a98288502492974f77bc775fd20095d69fa85c0dbbe30afe69e3e4e1da"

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
    "~/Library/Caches/Vaquero",
    "~/Library/Caches/com.bitwise0x.vaquero",
    "~/Library/HTTPStorages/com.bitwise0x.vaquero",
    "~/Library/Logs/Vaquero",
    "~/Library/Preferences/com.bitwise.Vaquero.plist",
    "~/Library/Preferences/com.bitwise0x.vaquero.plist",
  ]
end
