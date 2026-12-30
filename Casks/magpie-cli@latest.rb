# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8055"
  sha256 arm:          "16331a05486717e7b56b0d8abfd13bdca2fc75d48c3352c42c5f3bceb86c093a",
         intel:        "676098b4516f819f2c3e45df3297e020015395760f06b3b39c5ce9011225c355",
         arm64_linux:  "17318a465ab3c8b4a38977426bb63a77e326578d83e93de5f049f85cff373b88",
         x86_64_linux: "13095f4c11beebfedb4209036d1b04c7a7e9648e80cfb0e4b6c0f8a3f5a82c32"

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
