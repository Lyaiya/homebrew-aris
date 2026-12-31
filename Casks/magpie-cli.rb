# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8105"
  sha256 arm:          "2a36d85cfc595ba47869ba6fe5acd864f450ac4ae60bfd0707b05357e2c7df19",
         intel:        "37997631a2073943c677111d617d90ee063190ec6dffb5a2128e936bff3a2b55",
         arm64_linux:  "a33ad46cb29b62184bc955c82b537de88869f8e50f2f3ab2448684c09fe8c43b",
         x86_64_linux: "87aa78c4cba21c727c779397aa350949c05730ddba45bbcfbde4881b141fa91d"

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
