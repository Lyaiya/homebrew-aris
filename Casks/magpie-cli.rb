# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8170"
  sha256 arm:          "0b468c7c442d5dd20078ae8ca73bcb3f59db2e382b6e01ff5880fbd00b61f7e6",
         intel:        "4d3485bea2db061e679a538d3c71f374be51b6eee512ee7e4fe51b0f548e695f",
         arm64_linux:  "8c27872c5c249b58b86a3a4f5672fd257f4d2d1f02deae6ce0bb7b178f216972",
         x86_64_linux: "32afd3060fdd425564e1799d050a8f7ba7f8843974d422a1139cb550d604be6a"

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
