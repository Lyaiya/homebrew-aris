# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8119"
  sha256 arm:          "f32486387e02cb6caf992c77c246b89fa53c023f59ae1f8935249a9820386bd2",
         intel:        "c437da31c32ae13bd96317b483da714047fdb2f7fbc88d567000000e251e37b4",
         arm64_linux:  "a71624965f428a87ddf66f01f75cd4e97033424fca52921937c744ec496fd6d7",
         x86_64_linux: "d3bd573d28eae68e709a5df3f63dc7113012ea40182630606fbdcefaad1098ba"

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
