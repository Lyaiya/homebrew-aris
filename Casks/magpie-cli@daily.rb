# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7255"
  sha256 arm:          "2c68c277bea492f977e3bb0da9e4f74534141257700d0f6929b5734d16f98008",
         intel:        "d9c1f78a5155bdaa435bbc0cb44f27fa11ae1e6c31013a71464e99c8dccb2213",
         arm64_linux:  "955b77053e3b609ae6e6ce4556e6d9b121f27102e5b6f56b1d45405d537cf3d0",
         x86_64_linux: "4fff763a5530f6b07a60590727b9d6cb4685a0c22f96367cad9d97d75caa0b55"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=daily"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
