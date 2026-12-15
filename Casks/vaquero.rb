cask "vaquero" do
  version "0.34.2"
  sha256 "c5715164e1305530945fa63a02aca66133cb0c30b73795982def17ce2f9805ff"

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
