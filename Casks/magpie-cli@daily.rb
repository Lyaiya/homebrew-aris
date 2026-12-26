# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7771"
  sha256 arm:          "e9a1d089ce536c21d8f1aebc43592d1e08d61d832e492c4f0bf8937779dc9e73",
         intel:        "839deee1eb263a9b674e191922d6bef26e448322845b53f9580e47648b6f2566",
         arm64_linux:  "755f4039229d39373b6fbe455d2c9f72fbca44c237f31e1b9463b9f4889eb517",
         x86_64_linux: "6ed57edb77f14185dea68dc03f976b6de3dbca851530acf3867a2e64501d89f4"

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
