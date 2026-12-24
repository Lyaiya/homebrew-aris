# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7494"
  sha256 arm:          "e3dbba633c674376366124b54c56cbb18a629c0de888ff396ede316b05067f45",
         intel:        "df8057977c24ba98e1d0b0221e0cd37174b3784e6fc61216ab186f722f09aba2",
         arm64_linux:  "4fbb17c7dee17edf4eb0a6ba62aa0ff6ef78d7e26a2734b20ed6ff38c04833a5",
         x86_64_linux: "613d6b6bb00c13bc2077801b95acdc6231e99d66c1e341083ffdee268fd15def"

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
