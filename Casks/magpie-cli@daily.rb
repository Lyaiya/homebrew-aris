# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7926"
  sha256 arm:          "d3118040e0f0e4affa2c5f25d0234e50b8bc528b1a080a8fd1beeefa5f18aedd",
         intel:        "f16e329c0bf227b5cf594079f2847a48118433cc97f402534ef0972a8993cea1",
         arm64_linux:  "d486a045f15d29c53f688d28f8cc25a3fc9975b3390607df318d0e1ffd500a86",
         x86_64_linux: "573ac138b968b709faa92ecc3d90c44b04431b82e474266f900c58c01f52180a"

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
