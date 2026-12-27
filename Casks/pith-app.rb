cask "pith-app" do
  version "12.1.0"
  sha256 "a8b545469eaedec847524a5a5b57254ef66df890477124328d2b3f75e56a9ec5"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
