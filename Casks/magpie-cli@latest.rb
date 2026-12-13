# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6418"
  sha256 arm:          "e73f9bb85fcf1a5de838d7b44b76ebd5771441f345e73c6abed94fe311a8aca0",
         intel:        "be3cdb3dad39cd99e05d98577b28d76e64dd8b2578f1d1f753294e296ac67495",
         arm64_linux:  "1af86d4aaaadc0f43b347533807a7395d863b3cb6d3e0a4546ce22cd12060fc8",
         x86_64_linux: "8463d562d7b6736f8da3ba22f3cd760af55a6da7b85eab45f9b8594da04a789a"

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
