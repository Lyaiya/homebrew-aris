# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5883"
  sha256 arm:          "134de5c8c8310049332e25931685fd393c5cc788b8e3c4366370b1a4841a59de",
         intel:        "7289e648c2585486d2116b202f29b0f026c90670e1530aa8ac6d3c968097ed5f",
         arm64_linux:  "7432b929c8fcfc77cc4d0f5be072cbb91b3e8c5dcf5927524ad09eed6f8f9ac3",
         x86_64_linux: "e528e34f7fa74efe2041523ad3f112237c0a382d9aa034a52ccaf0a831ff63bf"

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
