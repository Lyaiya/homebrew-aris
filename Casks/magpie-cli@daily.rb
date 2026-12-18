# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6677"
  sha256 arm:          "3078343ca76b0062b229febbb56af5702eefebfefeb9bafb1677fba8e1034638",
         intel:        "2f2b887880f68999b2c24931de6bd9d84dd1b2867e9034542d29afeb5ecc0ec5",
         arm64_linux:  "e96588c47ff29a14de9a57407417957ff2116cc007a4675dc4e950adbf157837",
         x86_64_linux: "ff7963f28279937591621373783b58aaa50e912db1a83ba6f7cdf19918db6650"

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
