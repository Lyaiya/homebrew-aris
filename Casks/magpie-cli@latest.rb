# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6923"
  sha256 arm:          "61d39ffe07c548d05f654ba97110cdc3376c4c32d3a0e815d45a4688fb27cc8e",
         intel:        "588d218b72649a5223041ca41f7ea4d43f6b0e332a40e8f7fd8fc303547374fa",
         arm64_linux:  "071af8acce424059ef70207f00e9ea7f6ab295cac37afa97564782de78455ccd",
         x86_64_linux: "4b0bf532980209135bd07d9b552d666f1367775baa5fe1d44c15b7ebfd2f8531"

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
