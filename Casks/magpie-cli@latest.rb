# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6702"
  sha256 arm:          "f03fe1dcc64fb0044cccbf1f316ca1733d65f95491898ccfc30240a668d1829c",
         intel:        "11da2c2b479769d8e66652452ae56bc230696d5202d22196f8de0c6c818846d9",
         arm64_linux:  "8cfe0b59a1b77085aa4232e3468ff9ddbb87a482456e2e6de8aecc33ca1c3d3c",
         x86_64_linux: "d427f92688a1747cfc757635acdcbe3dea57ee7989879be2673fb2806f2b351a"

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
