# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6963"
  sha256 arm:          "9f5975242e75e71c24c1e8e4dce1d04b3801fcede49bc6fc797f40578b55e671",
         intel:        "9f574ddcf3d59c3d013d059409e389b8fdec6bc77aa36a536c4ed0d095f933da",
         arm64_linux:  "7a50fe703601d76fe6d35895457955794c8549c2c873214545fa7bc5e7158cc5",
         x86_64_linux: "6cf8387c4df59f67b5b2f96582390b952a4646d701c3dfd464f64bf1e0a153ac"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=daily"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
