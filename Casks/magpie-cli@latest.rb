# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7301"
  sha256 arm:          "f3fb053c2fd8a0b7eb93f6d77ef262fe29ce46bed8d5820abae5a4c1d86375a6",
         intel:        "79111c5438691abfafa731d1d2e0799a505414f7da1d221d7e464fdd288c9ba4",
         arm64_linux:  "e5be71e8fb313dd547f2778e1e399098dbb1c8f1ae04523e3beb719b25f5036c",
         x86_64_linux: "525947e8368f6fc1ec30d87de09427923ce42a5089e91095ab59adb7240af0a4"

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
