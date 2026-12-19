# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6810"
  sha256 arm:          "16f7612379e8bc5c21d1a2b75c581a0b1ce885f1e716905d8c570a13b7d1efe8",
         intel:        "65dfb127a2fff555814316525fdc8e8882dc56287a9a7cb8b358cf369eb96628",
         arm64_linux:  "9f0652224f6cd2f7fcead06bb82cf00361c62217b353cb3f37c2984e49f0ba96",
         x86_64_linux: "123940550660446242edb2c32e8fc3de4ae8406c1d80eb7ad6339a97765ede41"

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

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
