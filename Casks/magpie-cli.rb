# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5560"
  sha256 arm:          "e01c56723db4ac995c971294e0ab830ed93f91c21f841d452dbf16f79fc065e9",
         intel:        "117fcb23250f86f0e4f6f5674e17a2f43540a605fe08c2db955df3c3acc56872",
         arm64_linux:  "aa5147f6bff278c24d1c3211005553a85b108152683e8c948777b5d8af031193",
         x86_64_linux: "125ffb8bdc33ec75baceedd240d5e82dd6d2afc387b89558be193562772d825e"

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
