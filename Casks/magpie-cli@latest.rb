# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6650"
  sha256 arm:          "09016712bacc0027a4da1d8813d1c95624e70e7bc23c4e9b138313f5e9a40c65",
         intel:        "1ddff571104562755527f043d0ada39f08c892aee8b15c0ae938f35caddf6a26",
         arm64_linux:  "b3a0a73de52d380cce9608cb2145851486d2b9db16996d9ecc70c623b5c59070",
         x86_64_linux: "324962d808eb9342854bacf8ab31a3f565f166e3c441434f202272aeac3081dd"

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
