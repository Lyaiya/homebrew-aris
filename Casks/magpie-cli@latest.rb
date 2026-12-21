# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7041"
  sha256 arm:          "15ab5e836ad4a0c9649d8fd82ba8029fa6385992c5f1a48ab04cdef2c14bcde2",
         intel:        "62b1ed548dc6873a7debf7e7a5dbd899af28b08fd4f6a99d71a23de5da807bbf",
         arm64_linux:  "9c1a91eee68517f7b61c00487e05dea0644c56fc448c2aeaf2a73e0b837afe69",
         x86_64_linux: "dc6aab3908e64af941e425bd63368781c5c8c57a9ad3e48743a7f7a6271a760e"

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
