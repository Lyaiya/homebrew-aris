# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6152"
  sha256 arm:          "b2d06ca3ccf70714e6e8f9d1a63a0e358045028523462b094434e1e5fffa200e",
         intel:        "a8afc7f74e76c75fb418bd750a012a2639b47a4370102d926fae733627c666d2",
         arm64_linux:  "aa7a696a66ddc762385a59ac4b086ee4a9d6de22c7a30c0ac9b311f88e36191e",
         x86_64_linux: "64aa7c4935f9726910b28c878e245db8df3be4554ed06f46f571b117ba2fecc0"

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
