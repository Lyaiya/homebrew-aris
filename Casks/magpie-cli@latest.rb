# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7906"
  sha256 arm:          "9930f9ee288412b875a6ed58371ede713f94bb2a7c1e730f0bef1f1b1cc7dfd5",
         intel:        "d20cc54412c8e9e639107e53f24cca81abf872e68e0065335cc27b3e3b42f7c1",
         arm64_linux:  "176f5e1b8b5178f4ce443db6257f452f0aa13a0b2042f4debdddb1e27cb52432",
         x86_64_linux: "cd0e0c2a74d435b50e69a71bdbe9004abc05925dd9b508f4ea8b16d40c59ec25"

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
