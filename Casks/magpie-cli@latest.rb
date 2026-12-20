# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6982"
  sha256 arm:          "71912f7d5abc1f6ba8d7879f2b2b039ceb19f8e22ef90e4569226303d506e16d",
         intel:        "b467ecc0c389d4cd2b90bba7c19431406a586b663c98c3434d323ff75e8ede59",
         arm64_linux:  "f26c8ae745d91b05ba8c20fade4949b02eafa179619bda3eed6a543524d1c975",
         x86_64_linux: "71d84af6c397fb704a8a541930484982b3eae78d3b9de13144614ee39a7d0891"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=latest"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@daily",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
