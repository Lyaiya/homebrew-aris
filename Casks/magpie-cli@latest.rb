# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7960"
  sha256 arm:          "a57ed9cadc0aa62f989410422c416c097c9dd79b6201c599ebf0fe920d30e379",
         intel:        "b6170993d08900e3c0fc638d5b288b95ff6d8c6aa8e388a0c8bafc8d63bef422",
         arm64_linux:  "82b8a9a94df879f3073d12190383c6a92164b29bbddc4276763e242fb8ddb723",
         x86_64_linux: "2fbad382e2b43f8db703dc59096365e08d849a095d2f8602bf02f00ecba08b58"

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
