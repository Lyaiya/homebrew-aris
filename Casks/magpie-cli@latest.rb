# typed: strict

cask "magpie-cli@latest" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.5131"
  sha256 arm:          "e2751d0bd301d68ae255e11f8cb72de7ca4f4bb5f3c611967120c7868d797bff",
         intel:        "9e17483735e5ba4a1417cdbaaf0eac2e11bdf0e0f388b8d581125d9607e7d79c",
         arm64_linux:  "8690539ccda90b69f6a3f67222c32e83984254216a8fc9318153bccbd11f48e9",
         x86_64_linux: "b7d423ea4aeb0e28aa0aa9c6fb34fbd0e951047eaf1b4cf891680f298d805721"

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

  conflicts_with cask: ["magpie-cli", "magpie-cli@daily"]
  container type: :naked

  rename "magpie-cli-#{os}-#{arch}", "magpie"

  binary "magpie"

  zap rmdir: "~/.config/magpie"
end
