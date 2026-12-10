# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6059"
  sha256 arm:          "8d1e1fc45995ab64fcf027d8861602e6db73750eaceff610cb1ae7f834a183e5",
         intel:        "8e3a2bebe1223e6ff3fe9f35928378bea17729097c18b2d40830319bb0c12c25",
         arm64_linux:  "5108c2c17aebba1743c2220294da3cdcee02f699c4fbe3781e06ed75315021e6",
         x86_64_linux: "3a1f042cc051afa59b6e9ec85da1e263a7cdc0b68eb1c5fae7033faf578bb4eb"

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
