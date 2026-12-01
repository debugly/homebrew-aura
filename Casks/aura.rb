cask "aura" do
  version "0.11.0"
  sha256 "9b9acb175a84958e1ea6041498956b93779911e1c8f2e6f29e6b7a171fddb287"

  url "https://github.com/debugly/Aura/releases/download/Aura-macos-#{version}/Aura-macos-#{version}.zip"
  name "Aura"
  desc "Multi-platform video player based on FSPlayer"
  homepage "https://github.com/debugly/Aura"

  app "AuraPlayer.app"

  caveats <<~EOS
    由于当前版本未进行 Apple 开发者签名，首次打开可能会被 macOS Gatekeeper 拦截。
    如提示「无法打开“AuraPlayer”，因为它来自身份不明的开发者」，请在终端执行：
      sudo xattr -r -d com.apple.quarantine /Applications/AuraPlayer.app
  EOS

  zap trash: [
    "~/Library/Preferences/cn.debugly.AuraPlayer.plist",
    "~/Library/Caches/cn.debugly.AuraPlayer",
    "~/Library/Application Support/CrashReporter/AuraPlayer*",
  ]
end
