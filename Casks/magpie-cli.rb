# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6157"
  sha256 arm:          "2d247e6224de0c420362f90df018ce210038f798d6cc2020a88617d83422eb47",
         intel:        "b2b808c946e4246a77c341ade3db26351bfe27ea3a556d4cc3d46cfa8cb7673b",
         arm64_linux:  "89e34622d9e3d78cad680cf4bd35da881621b9e2d3c12e72908a155d3e4e56c3",
         x86_64_linux: "9beabe648de5d743bec4f95572afd15fcebd7c68e34e2c0d6cd69a860fa02e11"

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

  conflicts_with cask: [
    "magpie-cli@daily",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
