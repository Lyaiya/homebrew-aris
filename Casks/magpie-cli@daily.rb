# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5767"
  sha256 arm:          "9fae01646d61d67bdd6716fe28a7242d916eb2e86b333380198a0a7a5f5aadaa",
         intel:        "88d71dbb4a5783d731d4408664504f97f9c6f826e6059148a2f7389cc5963d03",
         arm64_linux:  "9f869f8c9dbb53a4b4bfb09a889da0dbc55653927bba85058c7b899592fa692d",
         x86_64_linux: "9d13ccf6414f4b02343535f4f9b501289edc095d7c38cf2fd8ec7575f80e3581"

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
