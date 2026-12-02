cask "litebox" do
  version "0.5.4"
  sha256 "7233014afa9d6b88ee75de271afd3c0adf5310036e0e343c373d3241e8e71317"

  url "https://github.com/Andacbasaran/LiteBox/releases/download/v#{version}/LiteBox-v#{version}-macOS-arm64.dmg"
  name "LiteBox"
  desc "Zero-VM, ultra-low-RAM native macOS Docker alternative"
  homepage "https://litebox.andacbasaran.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "LiteBox.app"
  binary "#{appdir}/LiteBox.app/Contents/Resources/litebox"

  zap trash: [
    "~/.litebox",
    "~/Library/Preferences/com.abasaran.litebox.plist",
  ]

  caveats <<~EOS
    LiteBox is an open-source, ad-hoc signed macOS app.
    If macOS Gatekeeper warns on first launch, run:
      xattr -dr com.apple.quarantine /Applications/LiteBox.app
  EOS
end
