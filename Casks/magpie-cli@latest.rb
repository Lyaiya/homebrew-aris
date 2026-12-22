# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7122"
  sha256 arm:          "9e3845154650e3fac45f52e3c43d6874bcb3183ee4749ad2962cd33bcb57ea20",
         intel:        "fecdd10cb80e9f997b78a6141f3d28fcd21ab8a56fa4550ff7ff4b5da12b0ef4",
         arm64_linux:  "2a1bef4bc415b28c56e00a18e732a665d0697c644a971ea2f26256cd9bc00155",
         x86_64_linux: "6b94deb2649f523094fb9e8ef149ee7ca758c24c09c254c0b90702690bf70e15"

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
