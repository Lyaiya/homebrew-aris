# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6228"
  sha256 arm:          "84244c8966dc88b61cb43134fdc8e3ff1656fddfda7ab25bb94563d2e981923f",
         intel:        "5e494b7abf03b554ec858cb0d359a619637197d7c397bddcfef00ecc74007479",
         arm64_linux:  "16f4f1bf6c1fd7b21273ae0a66e4cc2d1c18a53adfb71e22a3b01a65532fb9a9",
         x86_64_linux: "378fac9f189e3de47f9cca224fbae263295df28b29e95d15650dc7d0eb3816b7"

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
