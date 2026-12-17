# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6649"
  sha256 arm:          "70ca64bc8731342eafc6550637edeb8e06319b5e8a236277cc86ec383886174b",
         intel:        "51af10f13a2acc166e769b9869e3caa13ee0fa00ff7f7407273aa1bbd4c52b9a",
         arm64_linux:  "d06c3ffd7286655d8ed933110f2146688fd7e1425a5c5c78313ad58ad44bab03",
         x86_64_linux: "1d05e35d3907aed71ce6f0e45cb481db38ade4d1b0b5ae3ac7aae876a973270b"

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
