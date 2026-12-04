# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5550"
  sha256 arm:          "ec2d5b859d4d7fbc0510ef3b297b8b5b0236df47c75a1b299aa4d7d588b2b72a",
         intel:        "a6d93ac2cc4cce02fbcf1de440f4e83bcb364a6161c5d4ef4231afd6e856c306",
         arm64_linux:  "f65b473e43be4b5604d6eb7a65320f47355108b73946d9699461f898e894f639",
         x86_64_linux: "c61cebbf7d12e92892e5e44c3752f211e9a0978be6acee8235d3b113f421bd3e"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@latest"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
