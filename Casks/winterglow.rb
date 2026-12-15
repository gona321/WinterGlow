cask "winterglow" do
  version "1.0.0"
  sha256 "8baf0f2176e8dc171400619f1b8d3e843d6a41fe1f8fe3ca97d0a99bac672128"

  url "https://github.com/gona321/WinterGlow/releases/download/v#{version}/WinterGlow-1.0.dmg"
  name "WinterGlow"
  desc "Cinematic 60 FPS Metal winter atmosphere for macOS desktop and lock screen"
  homepage "https://gona321.github.io/WinterGlow/"

  depends_on arch: :arm64

  app "WinterGlow.app"

  zap trash: [
    "~/Library/Application Support/WinterGlow",
    "~/Library/Preferences/devplaceholder.YYYZ52PO.SnowFlake.plist",
    "~/Library/Caches/devplaceholder.YYYZ52PO.SnowFlake",
  ]

  caveats <<~EOS
    WinterGlow is ad-hoc signed. To skip macOS Gatekeeper prompts cleanly, install with:
      brew install --cask --no-quarantine gona321/winterglow/winterglow

    Or remove quarantine after installing:
      xattr -cr /Applications/WinterGlow.app
  EOS
end
