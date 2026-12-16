# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.6636"
  sha256 arm:          "f72ed5f6b9581396bc49c13e38d33994cd9ed33d5b79477f94e4dbd17dd018aa",
         intel:        "98f4aef558606e30b291359b6ef3cda18953174f056e3dcf8ff934230c30c7fc",
         arm64_linux:  "d07434c8ef890550bd820dcc13f214c8d2c2830186c5a6fd2282c25a55bba00b",
         x86_64_linux: "fac7ebf229c1ac02a7cf74428ad62f16d20b13791375567627309c2fe47b2455"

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
