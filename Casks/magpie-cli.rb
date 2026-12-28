# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7905"
  sha256 arm:          "eb4d0a3dc9bd7aeeaff8500346407ff197340d5584e5b10a3d485a5820f3f959",
         intel:        "56136e32d1d5c00399607cace34ff6ebfd668f236ee8235e57893e9b974669ce",
         arm64_linux:  "388d219b6a8089c10f2cd7e463d7a4ff9e34d78d4074257ed895544b7257b0dd",
         x86_64_linux: "d55f5d987b10b0f60e0e792d514c37950f21cd6b7ce750e1a1f2a102e02dffc3"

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
