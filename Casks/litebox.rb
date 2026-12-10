cask "litebox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.3"
  sha256 arm:   "0f83167e53a33ac075dffcf0002563ed8a57f1b705ca580f7fb4502311a94e2e",
         intel: "9d16bdfa8f2cff9ffce7cfaab9175df2bda9ee777e4d9ceb08b91dd4c21af515"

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
