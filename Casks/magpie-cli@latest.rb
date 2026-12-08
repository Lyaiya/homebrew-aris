# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5916"
  sha256 arm:          "68593caa23c564f035a02b4ec9fbe087e21922ab8239e88be50a2e2817be62bb",
         intel:        "778f11ecaa9a9f556d23489b9277fc5a57cc42bdb12e7bd5afc85d077ca03382",
         arm64_linux:  "ac7b48c69d8f982f465161b5587da28833bf45ca94de6ddd535fe79878745420",
         x86_64_linux: "afc290462aef937fd170421f0ebfc03069ee880170b7f0ef8982c3d98ad4fda4"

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
