# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7581"
  sha256 arm:          "3bf4908ba11572dd4a3a9a910da9e8df87dc318f810c1210422c777e4f9c9e4f",
         intel:        "8bfaa6dcac329e804851e75380cbbc7988eba907f6d534880e9a2d620960c4b3",
         arm64_linux:  "ec4eb3378f5bcac9ce6d280a7ccbe6b8c1f7d1dab07ecf5a9e9547fda97c9661",
         x86_64_linux: "80bc1e1158ffba2880900742a576a276703e9d9b647ecbce966a9f7f7b879dc1"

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
