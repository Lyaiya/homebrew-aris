# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6740"
  sha256 arm:          "c80eb90cd517b232bc05413fe15cf120d617ee864e34f0b5c0d2b3181485e8e2",
         intel:        "5e2be2929ed6500513bc682b3a233a0c1964c4286a1bd054d37f21439b69e2ff",
         arm64_linux:  "058caee2d52467e4414f83b8360ea4c3265d83dadd2faab70475ea24729d0f67",
         x86_64_linux: "1bd72a39fea94ec05d3881fd8336a8284bdc4e00397137d3e21570877bdf56a7"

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
