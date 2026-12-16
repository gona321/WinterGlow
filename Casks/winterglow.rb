cask "winterglow" do
  version "1.0.0"
  sha256 "2717dc46ed71e974cd1a1ceedf5a0b9a2a0b6ef5496e81f2cbf150f039adc31b"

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
