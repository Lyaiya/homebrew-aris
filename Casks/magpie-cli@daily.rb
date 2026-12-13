# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6366"
  sha256 arm:          "0468702dd17eccc5715780e728c1e71cab723bcf9ab92f77d3b07b2fc5356943",
         intel:        "6c05ef94a19a118d885f79eea305edf8420ac43ab99312fdb573865872af1e1b",
         arm64_linux:  "0c33d29fb7cb73c27d3ab4c334872733ce278db8696c9c4d2b01a71013afa611",
         x86_64_linux: "1ac15e1169d3a537c050685c8c942522581da705ddb9d78abb13865936608cc8"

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
