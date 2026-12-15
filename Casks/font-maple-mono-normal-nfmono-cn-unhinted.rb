# typed: strict

cask "font-maple-mono-normal-nfmono-cn-unhinted" do
  version "7.9"
  sha256 "76fe3a2e75d923b0e47e32147d81ad6142bf7fcdca4ecd576c9f6bd4355ede8b"

  url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/maple-mono-normal-nfmono-cn-unhinted-v#{version}.zip"
  name "Maple Mono Normal NFMono CN Unhinted"
  desc "Unhinted coding font with conventional forms, CJK and Nerd Fonts Mono icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url "https://github.com/Lyaiya/build-aris/releases/download/maple-font/latest.json"
    strategy :json do |json|
      json.dig("maple-mono-normal-nfmono-cn-unhinted", "version")&.delete_prefix("v")
    end
  end

  conflicts_with cask: "font-maple-mono-normal-nfmono-cn"

  font "MapleMonoNormal-NFMono-CN-Bold.ttf"
  font "MapleMonoNormal-NFMono-CN-BoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraBold.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraBoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraLight.ttf"
  font "MapleMonoNormal-NFMono-CN-ExtraLightItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Italic.ttf"
  font "MapleMonoNormal-NFMono-CN-Light.ttf"
  font "MapleMonoNormal-NFMono-CN-LightItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Medium.ttf"
  font "MapleMonoNormal-NFMono-CN-MediumItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Regular.ttf"
  font "MapleMonoNormal-NFMono-CN-SemiBold.ttf"
  font "MapleMonoNormal-NFMono-CN-SemiBoldItalic.ttf"
  font "MapleMonoNormal-NFMono-CN-Thin.ttf"
  font "MapleMonoNormal-NFMono-CN-ThinItalic.ttf"

  zap :not_required
end
