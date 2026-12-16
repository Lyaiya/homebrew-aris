# typed: strict

cask "tty7@nightly" do
  arch arm: "arm64", intel: "x86_64"

  version "26.10.1-nightly.202612151340"
  sha256 arm:   "02d4fe9f6c063e2af4498d85f364666f85df5d0c344f2ff7ba1dcca059f63ebc",
         intel: "e8abf4851c8e6962a0ad1e6b48704477eb00466d0436f9aa3e3074c5a779435b"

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
