# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8262"
  sha256 arm:          "a94e68465f6b3e6d42acb86f5b99bd568ced0e30dd2bf3c1acb68d3a44ba1bd3",
         intel:        "cf5bb0430489cc8a00311f403eb8c0691e19c8fcfcd2cf50f36ce82fad56f192",
         arm64_linux:  "f07b99ea53bcbc1df1c8113cd2590f41a4695cc8e9ac1b1111c9b564adedeca9",
         x86_64_linux: "511b6164c6f0f3dcf543609d8907df3b4b6135f6020c012b74855364333d33bf"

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
