# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5665"
  sha256 arm:          "c364dc90b2c86cce6de0dae090fe171b0c15fd79946a5a3b4f31427a2dee0fc7",
         intel:        "5d1bef0253c2628477a606e9a12140a000924f2e1d3dde0454e054a00a74f05a",
         arm64_linux:  "19a6873790f7bc8594ab07502954abcb3f971fe7942ec4548fd581ae2b7f3803",
         x86_64_linux: "ec1fd3fa701e9fa8d4dbcdd43613b45be50a18cecc5532b97b9df997eb8134d7"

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
