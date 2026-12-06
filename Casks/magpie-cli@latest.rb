# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5860"
  sha256 arm:          "cb134f0e72510fc413c44493f492eb5dac2d09613c08d52019e23f18aec5842b",
         intel:        "ae775d5b853fa8bb37a50411f96375e010d4b4c736d2eefaf17172c310919a11",
         arm64_linux:  "eb3fc34cf3c3ea7b82e6588b18c5a3f02c0667aad717d90bf89685c1d1840314",
         x86_64_linux: "999a4435fc3e3993cca72d65ffa5af45fef77cdcbb05b5a8c3925b45da70cde1"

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
