# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7830"
  sha256 arm:          "8e27b758984a41cb49306b883bcd8fe158e11a9fe9f69abc2d286fbaa36e0cac",
         intel:        "706900da8245419dc8a2ab7fa1ad04f2315e4b53365d180e407d36c24bd870ac",
         arm64_linux:  "72396126ab2839f70164d7d96f7bb9a4baf76711b772c4daf2fc4e4633801005",
         x86_64_linux: "52823fb07ffeac6daeeff29f3985290da212f90402f9f78aba1fa34d2d1d8b35"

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
