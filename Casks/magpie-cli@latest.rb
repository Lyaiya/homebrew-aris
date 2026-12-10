# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6070"
  sha256 arm:          "415f634582e1ceefb68c16da0917c4fd9128bd420083a1c50e85f46b36218f94",
         intel:        "7600c29388cd31fbce2d74223f6503c1fbcc0f65caa4ae0b72d96460d4568997",
         arm64_linux:  "c265cb3b034c9afc8533066b34b7f619132b73bbe36fb866778f6d34b7cfceba",
         x86_64_linux: "8c41edb974a23393a9feced108e6d88ed55a3d2632aa3339b4b3642a1cce70c1"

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
