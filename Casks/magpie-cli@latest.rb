# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8018"
  sha256 arm:          "e1861c4ae150f084b89ca015c4051de8550f190309def057c415035bbd9b3277",
         intel:        "d405b10493c932018c7868a959b15c42cd9e8e0bfa8baac3b900e78e75698966",
         arm64_linux:  "f69add5d8dbc21fe06734bfd573df4f2025087f8d9b733d053513742e199afbd",
         x86_64_linux: "3fc2ba9e96243ae835da41b53ea34b57ee9503dcb10aa3216160fcc3a7cc04ba"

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
