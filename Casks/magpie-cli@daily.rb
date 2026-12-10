# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6133"
  sha256 arm:          "bc98d826614e8d58b971b6ca7dae2b1d3ffd6454d92deacd68fb8190e3a0c380",
         intel:        "3a1467e347d6edd6a4cdf1d09a0fedbb156df0bde2e21d508180567035be5471",
         arm64_linux:  "4e731626d85ebbc359e02f1c028fe29b4a2b7ba1ac56c48b80fbc90c46f4a854",
         x86_64_linux: "4fe1e47f945542a2b4b8115eeda6dd430b8d82a7263e79593654a98fe9489212"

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
