# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8257"
  sha256 arm:          "c4ca2a5662e99dfb800c7a1ad6039265adaa045d5e227cb2dceea9921504093f",
         intel:        "b1ce9a7bda8f1e3fcfb5e4293a560514703e0c970123685098a347eee6d837c6",
         arm64_linux:  "e78b43e6f5a38b1b907102f5c1d064c6f7edd1af7f8026e15b306bd1c30f0800",
         x86_64_linux: "8e1a8ab7c1784f14885c8e5075e658fe33acde5952d5f289a8be71b91c4d02ce"

  on_macos do
    depends_on macos: :monterey
  end

  url "https://usemagpie.ai/files/v#{version}/magpie-cli-#{os}-#{arch}"
  name "magpie"
  desc "Terminal-only model gateway for AI coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://usemagpie.ai/api/latest?channel=stable"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "magpie-cli@daily",
    "magpie-cli@latest",
  ]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
