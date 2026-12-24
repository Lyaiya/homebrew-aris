# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7379"
  sha256 arm:          "1f8999410bc0915d2452b2aeca67221a0523b39c5c5907100f2021354720e118",
         intel:        "e3ca007d72fd40e0f6efece5b76e24e3e010da3d3316c0ac3f9df2320b0f0450",
         arm64_linux:  "706cf6bca612f500011da9a5f1cf529edbd915acfb619323bc86d84598d24e7f",
         x86_64_linux: "58d6815c0429d170a78eef4469c748e3c0e934494569a5f97d51e5ad4beb5f45"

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
