# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8107"
  sha256 arm:          "67b1736aff6edf76297ac6619d69cfc54b05dc6e0da27efb68613893418cfd21",
         intel:        "6181aa0119c58ef0bcc4e2f30fa06d5ddd538057029355938339f02440cd9dca",
         arm64_linux:  "6b29e8e2eb4bef7d362b44a5855461afc72d328c0d9c108ed73754839986eb22",
         x86_64_linux: "4f73e77fcd27eff065501b0a3bca4a30f6a599f10948ac304bb816bbbd981a2c"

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
