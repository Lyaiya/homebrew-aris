# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.7656"
  sha256 arm:          "f89bb8be120aef5131f26c06066e3a7d519c22f6f0a3d23b9ebaf2290141e18a",
         intel:        "b3cf4aa396b508cded144fc784b1bfe7055d9f888f08c23cf91c1aa121faa039",
         arm64_linux:  "d1934cb52c6d9d67494f37979bb75e8a0e490e1d46f90c71c7bad0331cab5f4f",
         x86_64_linux: "707401363b7a6c4a08bfe764dcb6e742955c4a1a498c0eb415c7883af49eb614"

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
