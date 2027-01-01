# typed: strict

cask "magpie-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.8218"
  sha256 arm:          "06dfadaa6c2503171b2407742ae85af8043a412758c443ee1b9fb94222151301",
         intel:        "315721649c947eae8e8b0f40192a696d07628967c729bf348587287aba5373e9",
         arm64_linux:  "38e12411fe91244f71df9d3ff397a1086a9c79df7f0aa7c41411d8b4d8d56b8e",
         x86_64_linux: "f60b3302881b2ec5031b529285f712e63bcc659e7ec04cbd24bdbee20223841c"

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
