# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6635"
  sha256 arm:          "ebc0d767b1ee4e5d094e45a8df52c57ec0d67ccd8fdacf9c91b128a39dd46875",
         intel:        "b719232122027b1472dbfa1868a4fea437dfa7e1e0928ac3d0879d9e4c229828",
         arm64_linux:  "f5ebdbb1344499cc85214829aaf26d8fd985909e12d6bb157ec61cb62057ccb5",
         x86_64_linux: "70523bd98815db641aa79aa4995e273cab26c8c30ed0ad6b88d0313919aa5b2d"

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
