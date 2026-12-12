# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6250"
  sha256 arm:          "d6bc81de1e180b665f6111686649f00314fdf39e800fe06398dc315a1e307cd0",
         intel:        "a293bed7afbda7677b12d5966027f9615ff00b34eedb948670befaf31b924252",
         arm64_linux:  "e09005dd9c0c26887ca27fbc192715e86c5422eadcd631b82beabb92b0a4189a",
         x86_64_linux: "ddae41df0228cc38b288e29c90f94ce158d07ababe9ed4697fe4bea1bfa186fc"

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
