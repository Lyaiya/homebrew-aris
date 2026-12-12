# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6312"
  sha256 arm:          "f4363aa7b1099368b0ef3c0b8fc2870fe4abcf9dca8cd33d2ab5cce57d5f20b9",
         intel:        "0d954a7ff1310b4f526c8ed207cc0f4f331f9d70e206d41a0963c8b793f67b85",
         arm64_linux:  "3ccb1a63e14f1a7e79d660e74dea98bde5439c277a35920c470a204faafef291",
         x86_64_linux: "ad00b25494c63a74e116fc4591a1316219df916850f088bcc4bc1855f8ad5ec3"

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
