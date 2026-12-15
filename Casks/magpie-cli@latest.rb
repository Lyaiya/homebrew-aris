# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6548"
  sha256 arm:          "90d294f84c83f3181cacafabe399bf6f7fbb1725d3d6e6ea64374df81a701a4c",
         intel:        "3cfa09b9f8af3e0e61fb40150c8402c1addadbe9b15fc3c7afeb1df3bbe0a65a",
         arm64_linux:  "ce8610f682207cc943445ac49401572ff7192ac2a03d287456c1478d61e04f62",
         x86_64_linux: "b56f254fa6ce50e66770cc4c82d56e39ec9810dffd79220b76d1c731c892b110"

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
