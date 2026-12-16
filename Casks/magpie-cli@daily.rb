# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6577"
  sha256 arm:          "0aacce7a0e8286be9cb309b4a4092922008e8b9ac3cca7d29d63269cd8236941",
         intel:        "b3556dd15f58df2c2201743bf1ec512a6519ae6d1fa4d26b682897dd07e2255a",
         arm64_linux:  "3f56b14b048cf2c02c4bc84780f2b36feb795f14ebb0b04a0d4f9ff893deca9b",
         x86_64_linux: "96a2925d0207c8d91aef9e3e5b94deaa42338bfc8a4bdc0e3187dbf2173fe14f"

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
