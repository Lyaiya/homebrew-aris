# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6632"
  sha256 arm:          "be979941c7e65efa644bfb58eb9344195a3a07650de73bf37fa13518cf383630",
         intel:        "7286ab97502d2ef1c102c96fefd819320958f9d5cd6e785323651092127bac50",
         arm64_linux:  "dd1634073e4e2c254e39a14467f5e9ecf0d60fac968d91ae7acf4877bd82896a",
         x86_64_linux: "43f2fb42a4e7bd395dcc5494a1050326f810b71b1be2ad2543af26c1c5bd1902"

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
