# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6463"
  sha256 arm:          "4b39cb6948f4bc408d1f3e536e9b614fa12e57b54c0c7cffdd7c1a20d2777bc7",
         intel:        "3905ec5f3a0884d694c8d084755ff5d0a613448bf3861364de847635b7a334ec",
         arm64_linux:  "098bf3867530585f8688f8ed5174d23647b84f9c0d15539b549ab50bd8b52938",
         x86_64_linux: "3bfffbf76e6f7a211d1a63ccbed947bbaa15c35435949454fb782ae3dc7066c3"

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
