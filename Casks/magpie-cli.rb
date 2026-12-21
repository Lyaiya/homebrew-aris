# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6651"
  sha256 arm:          "81f34aa69d88d5070af78b56703288891c4c839fa8759ae4df8c6870a4b24f9a",
         intel:        "a3687bec0c8540cf0121492b32299818c2dee437fffdaa430e9f4f320b543d77",
         arm64_linux:  "165e80975793c26c7f0d07f725e2a6a823e79bbd033a10c3bb94656cebb39733",
         x86_64_linux: "da8fc1364600723415c6103932a0abb78b5aa623b7eaeb55980e8a6ff193bd72"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli@daily",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
