# typed: strict

cask "magpie-cli@daily" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5910"
  sha256 arm:          "eddfe4fe5e31902a782c194d488b3ae159e8eb36a9d37b90a7733070039e87b3",
         intel:        "dc5c91818a15868a3eebfee40b28016f7828fa82e7909ab9d9bea4b5b6734dcd",
         arm64_linux:  "a739cde04bafe647dd2504f2128781b5cfd131ce973f1f5ad5abe1d532b8e6d3",
         x86_64_linux: "97dcf625af3085e115144e0641405674d545262a0b735774b1207d8a2df14e5a"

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
