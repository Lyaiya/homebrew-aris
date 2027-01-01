# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8185"
  sha256 arm:          "0a95a32955b4e2acb6eef716d1aae36ec3c965bce3eda484ed76f6826285ffb6",
         intel:        "70f2fd89686714ce4787c7044b29d01e1b713537503e205f9e65b1f7f3052778",
         arm64_linux:  "5e736e70a8155e0d7430f8ca5659e71c1a02557844b0652eaedc2666de9b4e7f",
         x86_64_linux: "f863f7d212e8bf1797feafe81dd502abbc67ad2f4eeb5826a9f972b33bc11c2c"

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
