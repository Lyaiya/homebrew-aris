# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7493"
  sha256 arm:          "9a1b00522b682af0ec4d8e429a55921463136d19677c79d0c3c04e0d66f18d76",
         intel:        "d9203399e6782cbb609a27f06be4a171107c01502d19090ee8f5f9861ad0f535",
         arm64_linux:  "1693cea21ab971a22842fd40e47795dcf16f1fd2412e996b131c9e3a6ebca40a",
         x86_64_linux: "d7fd94e1c4991abc94a67e1c7253505ef7b0a7fbcf103b526c143d98531c4072"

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
