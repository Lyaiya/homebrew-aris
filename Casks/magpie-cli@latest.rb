# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8156"
  sha256 arm:          "48c4e73561aff56527de2a243e1ccc8848e3daec4a41e42c2f940bde7ee4a7dc",
         intel:        "8594409071a285b2690ad4baf51bd0140bb08754966d488d1e363db3d0d7c70c",
         arm64_linux:  "318eb853775472b0b7fb1e8aff694f0ab1186fe1dc35b0a388f0179d0358ffa6",
         x86_64_linux: "c034ec5896ef02713aebd7e34ee87b205f39b69b072c8f6892c86470d7a09268"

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
