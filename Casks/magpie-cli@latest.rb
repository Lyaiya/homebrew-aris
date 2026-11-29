# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5083"
  sha256 arm:          "e1015c6290b2c2ee6a64841a4376ee72da6f6c146b93d0a9c7b51fa58609106c",
         intel:        "8ef03fe40a325ee6a2b06e0cb7ce1416728031342e99349516fb507ad9133fca",
         arm64_linux:  "d83e9e39494b80b43512bae9b469fec8ae8972aa3dfc435e82f53ba7018e371b",
         x86_64_linux: "82e4afef572e915087d0c4cf6c68cec9b5d10a5ee6b796e3e1e0e708d1fcda12"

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
