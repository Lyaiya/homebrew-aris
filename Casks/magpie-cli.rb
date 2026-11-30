# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.4916"
  sha256 arm:          "1701dacf310a6acb04b84be135ef949e9b1026f9413273247c3fe1da95f3c0cf",
         intel:        "576f25e8de7ce389d7edab4a7537236c7eb997f4ed479ecb3f518fc8e2cf10bb",
         arm64_linux:  "3c51ddf73e67b275222ac1c2995cb88a4be9f740e8ce244077380e5f4e0b5f3e",
         x86_64_linux: "c2d1b2a4d376442eb6988324cec7b5796a373fd64507d2ac1c30b741eb313732"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: ["magpie-cli@daily", "magpie-cli@latest"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
