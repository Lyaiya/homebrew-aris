# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5295"
  sha256 arm:          "c017299e278aa85053776304f3c5f099b69bd715f7e4c178eee8cb61fa2542b1",
         intel:        "9d151c76dafe046c727167671063265993f01829259bc074fee097e81eb2c5ba",
         arm64_linux:  "dba511a9bf979af1af3a78e2e0f610d170e4e70cddcc8b14fb14e9db5b278617",
         x86_64_linux: "39ecc83d189c7eb8cb77fef028d6db0706f267e7f69474d73c219df457ce8b84"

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
