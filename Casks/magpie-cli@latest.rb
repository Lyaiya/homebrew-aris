# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5057"
  sha256 arm:          "100608086c237f5027f6ddc72b84db74f0232500270a062e996db94bf79d0e49",
         intel:        "99c45f8743a4f86d757cbf812c14237c0681ab16610703440c4ecce1752acdc8",
         arm64_linux:  "32418915ee4c902ac0c14948ebf8484d0cd72d8c53bd9c7c938bd2d0212f7850",
         x86_64_linux: "724460c7ca318a321b0344bb76e8896a0ccc8424530dd081c9aba060e2f0fdda"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
