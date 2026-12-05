# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5717"
  sha256 arm:          "ca0b3c7ca5c9b075bb1e454730673325d9a40ecee817ac0491a820e9ec80c8c1",
         intel:        "0eeba3f1c52d615e2d293f93c239032d6167d2cf93c90d3caef9a5fd32155460",
         arm64_linux:  "368529b5584c8b3ac1ee29e2a984022098cc83317f7c2d27c94d7a3d2cdea225",
         x86_64_linux: "f1a840272193a0ceebaafec675cb1104d6116d7c367b0f9c6df9fb8048e64a77"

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
