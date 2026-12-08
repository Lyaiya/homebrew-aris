# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5925"
  sha256 arm:          "aa204689af34243b985c551a337ddab97532fa128a95206e325dcb0852859fa4",
         intel:        "94b1e8548e07b09a2a6d6dca7b3c2543c82777ba6f7fe7d6b671588ca8c39ae3",
         arm64_linux:  "3fb67e627268dff7d7210bc99c39408cf92a862cc6d8fb02dbd48f6601221229",
         x86_64_linux: "67bee6da276b5f271016d70bb40e12bec870798de619cd7c3f7a089415088afe"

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
