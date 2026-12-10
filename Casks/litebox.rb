cask "litebox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.2"
  sha256 arm:   "e0cbf3969f1151b85eca4153ef70a778da80a85e3933bb40f1a725aac79674fc",
         intel: "630ba6758b4e5131c34a6fa65026df8d5c86e07e3d2346c1283a944059a0aea3"

  url "https://github.com/Andacbasaran/LiteBox/releases/download/v#{version}/LiteBox-v#{version}-macOS-#{arch}.dmg"
  name "LiteBox"
  desc "Zero-VM, ultra-low-RAM native macOS Docker alternative"
  homepage "https://litebox.andacbasaran.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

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
