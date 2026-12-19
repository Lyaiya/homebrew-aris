# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6832"
  sha256 arm:          "25f13fe172b89f1c87eb1edf2cba8ec07fb24620c66b5cc857b6a954b675a47a",
         intel:        "164c87762868cd97eb4afaac1249640b19a41ece81dcf207055d8740ee69d02c",
         arm64_linux:  "7e458bb78d16370e5a5bac663e82a571a5fd7f351dbf8b884e98642c2efe5c24",
         x86_64_linux: "cb531eae215fe84f16e8d96464acc97dfcc0657f00c7b536f33209e314821e0a"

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
