# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5178"
  sha256 arm:          "6e9d50ea2f3432ceadae41182504f5deeb9b7cbe91a246403a3345d3bc045b37",
         intel:        "edf8b3589b39304142ee70d35fe75db8e7ff73aa7381404e68ad0f19a0d50d70",
         arm64_linux:  "3c07d0d13402e817cd8c02dbe40cd2c22d064f7bf1d77e494ab2e23a19b4b6ef",
         x86_64_linux: "9fbbefe45764caf5896af14b5bd0364ae1ef29a1301859e479159535e5b162f9"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
