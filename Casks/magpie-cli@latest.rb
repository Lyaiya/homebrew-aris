# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6774"
  sha256 arm:          "501b08cf7e5900afa54112f15e11b2b6bb2ccd1fda87ad38e1a4e533c0cfba66",
         intel:        "386dba0c8deda5afca3686e2842145bf094b18431a69dab278ac8ff5a23be2a1",
         arm64_linux:  "7b4d226cfb5b6b3b5c4a0567494b7de491e98092579464e599b2e50177ce413e",
         x86_64_linux: "7a0b371087426a845df2db2e839725934f2881da1c993bf6f39b78aa962dc8d8"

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
