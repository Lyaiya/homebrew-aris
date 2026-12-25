# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7675"
  sha256 arm:          "9222a27e152ed941c38c4df835831b033bc920c4fbc425a82ee52efd13d75c0b",
         intel:        "ae05c03ce75cef71b506dae6c05d03f4285720a0bd53a4e1f093a5046d9c1643",
         arm64_linux:  "8cc753591df4cae58d5f92e32a3151edef7094c4fdf70822de1848e6b56182ad",
         x86_64_linux: "42bdad1270f696cb74485f5882fc9d058892df45698373736999056183f65090"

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
