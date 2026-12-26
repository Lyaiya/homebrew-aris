# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7760"
  sha256 arm:          "bbf0a3b3f49a81623e3672e2d74da55ca391aa8c437a65b1edf26b91c4b5d102",
         intel:        "fc8278980caf34effb94ae9d48e5916eeb8a715c5e17ea49f95390cdece0d14d",
         arm64_linux:  "d2dac928029a8579fe0fe54e662a825287ad9dddef18ffed4c13ac07ae81cfc0",
         x86_64_linux: "a0077bd85990223728223c31154f588b424d13c228449226d2e731f659bedac3"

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
