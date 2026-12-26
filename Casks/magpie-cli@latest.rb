# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7791"
  sha256 arm:          "20d754a9cfe023830c2ca64e32d6a782a6c3579ced60cf7bc04b1ab7f4bd7093",
         intel:        "08fcb84b39f3b2f3b719836782f6483bc8fe64800210041cebba0e132ae94f45",
         arm64_linux:  "b4ad0a8da2e70f73155f6906f6526077e118344ccd4b114a6a181ada3e16fdaf",
         x86_64_linux: "a9d720510bebb9dcfc18bcf25fa6caf08539fdb97ef34377c050f022721ee78e"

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
