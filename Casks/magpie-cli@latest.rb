# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7013"
  sha256 arm:          "1dd10e1f476f68633b073e47a4bc3ff0de92db734aba4b92b709402e12b91d28",
         intel:        "f57016b0f21c84a4449a33c88f65120f6c2f4a801cf62000bb7672abcdc5e027",
         arm64_linux:  "8eea4e8fea0db002b62531cf9c6ce12686b80f44e1caa9430cfa3df72e80fd75",
         x86_64_linux: "90c2eeaa30cae3863a4167fca9d17ce932afe5098d752933c91941ead477c8c1"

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
