# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7217"
  sha256 arm:          "9de8d533eae95606645a5ee017fa71ab66d39976cd6a75f39bdfae8a0a7851f7",
         intel:        "7d8f2097dfd57c6e4a9373e3733adc3ed267a9c79fed52efe23da0b25d2fa80e",
         arm64_linux:  "4ad29292a01c3f2fcab18cf82da2629624a4f863ba7f892bc1bb0f78f2b3b3a5",
         x86_64_linux: "7b0516764bbf7de72d29f3df27012323d37543ee6233a17b48a10d91d02ab45b"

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
