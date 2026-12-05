cask "litebox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.8"
  sha256 arm:   "5a4f727293b0516857a0b581fdeafa2d2213fd1a7b7d5e3dc7fe5a9d6a9057c5",
         intel: "168913fd530881fc1a9d987614c3583437633f1507fddf9a0367f16d140a8faa"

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
