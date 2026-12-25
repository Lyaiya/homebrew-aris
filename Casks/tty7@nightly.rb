# typed: strict

cask "tty7@nightly" do
  arch arm: "arm64", intel: "x86_64"

  version "26.10.1-nightly.202612242221"
  sha256 arm:   "5f3293cdfd8ba6b791f91dfcbaddb2987b38547a41904e2e9760cb56981727f5",
         intel: "f446c80c430b5db91004ae6654fe1cb36579c6b6e5315beda4102c6be4c232c9"

  url "https://github.com/l0ng-ai/tty7/releases/download/nightly/tty7-#{version}-macos-#{arch}.dmg"
  name "tty7"
  desc "Terminal workbench with persistent sessions and remote access"
  homepage "https://tty7.io/"

  livecheck do
    url "https://github.com/l0ng-ai/tty7/releases/download/nightly/nightly.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: "tty7"
  depends_on :macos

  app "tty7.app"
  binary "#{appdir}/tty7.app/Contents/MacOS/tty7"

  uninstall quit:   "com.github.tty7",
            script: {
              executable: "#{appdir}/tty7.app/Contents/MacOS/tty7",
              args:       ["server", "stop", "--quiet"],
            }

  zap trash: "~/Library/Preferences/com.github.tty7.plist",
      rmdir: "~/.config/tty7"

  caveats "For in-app updates, choose Nightly in Settings > General > Updates > Update channel."
end
