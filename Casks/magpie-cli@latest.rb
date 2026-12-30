# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8082"
  sha256 arm:          "efc91a8ca4613843b117f352e6d99d22dc3ba10c3d0dd18e5d45d5170657a4d2",
         intel:        "03bfc381bae39d87b7ad47100e9c1231426971657581729f655d9318586218d4",
         arm64_linux:  "34c9edcce7746e2366ee05a0a32da4698d8b1a28e292cfd3cf7c931ce4108025",
         x86_64_linux: "55db9b599cc4dad8fbb7dd80ac787501b1ab659858bdf4799788e7007d9013d0"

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
