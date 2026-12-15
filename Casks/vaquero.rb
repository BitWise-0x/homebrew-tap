cask "vaquero" do
  version "0.34.0"
  sha256 "c3105d3dbd4a32f3f5b039e4f5ebb78cb076e568e7daf8115849893133383dda"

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
