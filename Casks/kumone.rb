# typed: strict

cask "kumone" do
  version "0.4.1"
  sha256 "d0cd68de558916844ef1633f5e122d632cce9d925921f568c1208ac3a7b8c72e"

  url "https://github.com/missuo/kumone/releases/download/v#{version}/Kumone-#{version}.zip"
  name "Kumone"
  desc "Native music player"
  homepage "https://github.com/missuo/kumone"

  livecheck do
    url "https://github.com/missuo/kumone/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Kumone.app"

  uninstall quit: "sb.moe.kumone"

  zap trash: [
    "~/Library/Application Support/Kumone",
    "~/Library/Caches/com.apple.nsurlsessiond/Downloads/sb.moe.kumone",
    "~/Library/Caches/Kumone",
    "~/Library/Caches/sb.moe.kumone",
    "~/Library/HTTPStorages/sb.moe.kumone",
    "~/Library/HTTPStorages/sb.moe.kumone.binarycookies",
    "~/Library/Preferences/sb.moe.kumone.plist",
    "~/Library/WebKit/sb.moe.kumone",
  ]
end
