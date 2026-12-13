# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6343"
  sha256 arm:          "ae49aafe9cdfc509cfb19081dd002d07056f12dc10f6f817cbfac5e1d08ce54b",
         intel:        "7195e67beec1ae7455a5b1ff2253991ca093e6fc11522f7b139aaa3baf291c1d",
         arm64_linux:  "514fd8fe4aa22040393751603fbd3e4e97cbe700e552663954954289843251ed",
         x86_64_linux: "3ce66179c3df746ed21a83ec3541ac4977151b987256fea85293081be083be0d"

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
