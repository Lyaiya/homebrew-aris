# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5773"
  sha256 arm:          "8fe6ba194ce41dbbabde4ab02c6842c802d7f203a81e209d3c839abc140b257f",
         intel:        "e8b1a82fb3fb8e9ccd2ce0323477e2da13c0d1b1b1be0103af7a0567a8895e7e",
         arm64_linux:  "4fa2bbbbde0110b010ab50d487065e84d182b9fb442ae02c9c50fb04a3dfd015",
         x86_64_linux: "84fde064986b6f7714ebd1ea358d7d6d8ca218dd340f3a9627541030d09c7767"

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
