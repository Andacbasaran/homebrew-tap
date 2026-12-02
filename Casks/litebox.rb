cask "litebox" do
  version "0.5.3"
  sha256 "d0a4f6aed9ed572cc06fb5ff74685f1000c146862f2baa38dfc1dcc0fc89739e"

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
