# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7856"
  sha256 arm:          "0105ec7844e5d95413f5a0519652052eed424da5c488206624a3c65e1cc989a3",
         intel:        "bc4c2765f3db1564ddc06f57eebb4cb3eaeb0bbccc6882b05b0d72be2fda5b38",
         arm64_linux:  "a4c398622a4230e4a49d3d0b3bbe5037ae015472a3041401a239c8812a77e388",
         x86_64_linux: "84f698d6a11bb2bf37fd7acce9a47fce3bae936f33ca12b92500ef7d0d01d6c2"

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
