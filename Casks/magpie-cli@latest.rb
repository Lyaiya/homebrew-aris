# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7081"
  sha256 arm:          "53fa15260caccd3b3f1bc47a96814547c3af6865509df7aaa27707077828bf79",
         intel:        "10348e85b5d1a4a9b5997484f1405172b0a8445f83f5dd23621c36cf71e98501",
         arm64_linux:  "bbea32fdcf2fdcb3c56b234ce01426d9fe2156f07b145a678da975eace900c26",
         x86_64_linux: "5288e4d1833e14e1e4b1a37385de2dca14e5918d8e513095df4ef52599c6e7b4"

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
