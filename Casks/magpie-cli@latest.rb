# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7933"
  sha256 arm:          "e9b2988b9c1e471a2349420ac400123a8f0788360ccd0cc7f9b710efd5505bd0",
         intel:        "12ecd38134921f84f0c3cac419bfa508db4944152fdeda58d48ed002d2389a0d",
         arm64_linux:  "0131ac51fbd98b7b1039bbd4b628bb962abcfcaf686a6e4b922c2196a6f6f25d",
         x86_64_linux: "caf87377a0a553705bc0cd0b750e90f54a6a36d15ef85b049deadb4b6058f583"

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
