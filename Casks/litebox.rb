cask "litebox" do
  version "0.3.0"
  sha256 "e0fc1081e7e7e34d618908de4d8e6be3fdb30ab962f71185562ea382f8ccd253"

  url "https://github.com/Andacbasaran/LiteBox/releases/download/v#{version}/LiteBox-v#{version}-macOS-arm64.dmg",
      verified: "github.com/Andacbasaran/LiteBox/"
  name "LiteBox"
  desc "Zero-VM, ultra-low-RAM native macOS Docker alternative"
  homepage "https://litebox.andacbasaran.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "LiteBox.app"
  binary "#{appdir}/LiteBox.app/Contents/Resources/litebox"

  zap trash: [
    "~/.litebox",
    "~/Library/Preferences/com.abasaran.litebox.plist",
  ]

  caveats <<~EOS
    LiteBox is an open-source, ad-hoc signed macOS app.
    To avoid a macOS Gatekeeper warning on first launch, install with:
      brew install --cask --no-quarantine andacbasaran/tap/litebox
  EOS
end
