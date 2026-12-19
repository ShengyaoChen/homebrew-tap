cask "ai-usage-rings" do
  version "1.3"
  sha256 "de81db295e31b753d75386d8c7e813a481647eef1d696cecbcfaabd7ac57ff31"

  url "https://github.com/ShengyaoChen/ai-usage-rings/releases/download/v#{version}/AI-Usage-Rings-#{version}.dmg"
  name "AI Usage Rings"
  desc "Menu bar app that shows Claude and ChatGPT usage limits as rings"
  homepage "https://github.com/ShengyaoChen/ai-usage-rings"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AI Usage Rings.app"

  uninstall quit: "local.usagerings"

  zap trash: "~/Library/Preferences/local.usagerings.plist"

  caveats <<~EOS
    AI Usage Rings isn't notarized by Apple, so macOS blocks it the first time you open it.
    If you're happy to trust it, go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
