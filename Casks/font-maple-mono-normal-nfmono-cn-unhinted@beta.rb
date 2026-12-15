# typed: strict

cask "font-maple-mono-normal-nfmono-cn-unhinted@beta" do
  version "8.0-beta.4"
  sha256 "4d5a6eb45514524634fb4bce35846a2143e18b8d956a77481f1a9c5433c10555"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-nfmono-cn-unhinted-beta-v#{version}.zip"
  name "Maple Mono Normal NFMono CN Unhinted"
  desc "Unhinted coding font with conventional forms, CJK and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-nfmono-cn-unhinted-beta", "version")&.delete_prefix("v")
    end
  end

  conflicts_with cask: "font-maple-mono-normal-nfmono-cn@beta"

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
