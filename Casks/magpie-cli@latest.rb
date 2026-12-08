# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5962"
  sha256 arm:          "ea686f3f97582daa5d589d9cff03d006d6aa768d7a4f0de4374b1365eae0acee",
         intel:        "84d9a606e22769d5477b83a47c46cf8b60d7b6481a1690a6d5abd45fde6e637d",
         arm64_linux:  "a6d38ad8cf55ba42efcdb8f1efeec16f2f09958637f68e4613132d13fd5e160b",
         x86_64_linux: "0dde77a0fa5679290ce377c482cb5572bff20147a5c548fa5ed9587fa5ac5912"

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
