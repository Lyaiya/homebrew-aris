# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8045"
  sha256 arm:          "5f8664bfa67bb8e5011b20a2d5119e1e1862ee633f8c429ab82022d6b2e9fd52",
         intel:        "134969374015d54b965d011ff833661586e1a779ce7722644c3db2607f7a7966",
         arm64_linux:  "44ecee1422d4ecb9f7139be4b60c88c6e13a77d3b5a39dd903690f621cb0f127",
         x86_64_linux: "40d2001d73485cba27fcbec0dbde7eca928a3b24153f5f4331c339c5d6bde6f0"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli@daily",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
