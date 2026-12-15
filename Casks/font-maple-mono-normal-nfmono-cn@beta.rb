# typed: strict

cask "font-maple-mono-normal-nfmono-cn@beta" do
  version "8.0-beta.4"
  sha256 "dd413d4cd58ced286e14dd125ed2f7e5e9d1a27659bd3d1b8a01d0ac5b3506d4"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-nfmono-cn-beta-v#{version}.zip"
  name "Maple Mono Normal NFMono CN"
  desc "Coding font with conventional forms, CJK characters and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-nfmono-cn-beta", "version")&.delete_prefix("v")
    end
  end

  conflicts_with cask: "font-maple-mono-normal-nfmono-cn-unhinted@beta"

  font "MapleMonoNormal-NFM-CN-Bold.ttf"
  font "MapleMonoNormal-NFM-CN-BoldItalic.ttf"
  font "MapleMonoNormal-NFM-CN-ExtraBold.ttf"
  font "MapleMonoNormal-NFM-CN-ExtraBoldItalic.ttf"
  font "MapleMonoNormal-NFM-CN-ExtraLight.ttf"
  font "MapleMonoNormal-NFM-CN-ExtraLightItalic.ttf"
  font "MapleMonoNormal-NFM-CN-Italic.ttf"
  font "MapleMonoNormal-NFM-CN-Light.ttf"
  font "MapleMonoNormal-NFM-CN-LightItalic.ttf"
  font "MapleMonoNormal-NFM-CN-Medium.ttf"
  font "MapleMonoNormal-NFM-CN-MediumItalic.ttf"
  font "MapleMonoNormal-NFM-CN-Regular.ttf"
  font "MapleMonoNormal-NFM-CN-SemiBold.ttf"
  font "MapleMonoNormal-NFM-CN-SemiBoldItalic.ttf"
  font "MapleMonoNormal-NFM-CN-Thin.ttf"
  font "MapleMonoNormal-NFM-CN-ThinItalic.ttf"

  zap :not_required
end
