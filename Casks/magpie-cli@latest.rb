# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5235"
  sha256 arm:          "1f47333e4b3ead8999ad7b9f65b63cd855047c5dbbff6d068fcadf460fcfe28e",
         intel:        "996226c4b9af539beee2a96714e9ede2d4fa11391625f5a875580d2fdc4464ec",
         arm64_linux:  "d1481f7de04971285f204e439a8a2f155e9612817951a0712b42eda9ea43a52b",
         x86_64_linux: "ae690f8037753312632e4c6c91e55a6f834c1e1bff3eab82b3fbbcbaa697360d"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
