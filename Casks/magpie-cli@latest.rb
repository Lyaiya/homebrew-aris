# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7158"
  sha256 arm:          "34371010b16b844eb3924441ebfc15d6d059cd81ebd9fa375f3316fc72694862",
         intel:        "496a141a916211ee2eda99300e7507d655c70d8f9778cc6ca15c5b54377d1304",
         arm64_linux:  "951395eb0beecad0729b5ab748a884f22280f7c87e7069eccde2cf5a94cdfe61",
         x86_64_linux: "f01051d54e1142852d761f305e3a729004ed1be63d6f180aac674940b6f98c4d"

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
