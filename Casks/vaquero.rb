cask "vaquero" do
  version "0.34.7"
  sha256 "aac72de55bca8fdf0acfcbfeb24a3707f6715fc40d93f3b6adeec80d21f7cd15"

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
