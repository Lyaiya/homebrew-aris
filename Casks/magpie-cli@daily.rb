# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5655"
  sha256 arm:          "dd636c1d049ba35afd03f6218bf4bda71b65cad6818f9b8cb29ba46018369941",
         intel:        "02c745972276c1404380df0a222ed06576295be38ce0668694ef9073f2044385",
         arm64_linux:  "7b780abc7e176eadba9fe76bccf8e4ab821bd47364d25a6a268f505db949d6a1",
         x86_64_linux: "4cde9db1723cbb285e511de5d8e27bc3c175f30a4922d6598a6448c3b98747ef"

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
