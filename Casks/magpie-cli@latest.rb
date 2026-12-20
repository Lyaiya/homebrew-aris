# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6879"
  sha256 arm:          "8d34c301557bc96db98dd347e753ea4940e1e4c9e3a4b05b4c3fe3548dc6116e",
         intel:        "e404c7fc6564423a4a091643de6dc8b7f8db6196d2981f97614500deeb5255d4",
         arm64_linux:  "f2b7f060df519826fe4a5dd355f087cf20b5b197075a1a141327e206b9eb4973",
         x86_64_linux: "dc0931ff034a0e7b446b9fbbf14fc41c3a82ea32ebf274262475aea75ebdbec0"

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
