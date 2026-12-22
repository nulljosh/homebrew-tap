cask "pith-app" do
  version "11.1.0"
  sha256 "302bed567de4ec7016fcbc3a3179b4d1c784fcf94038612c80344dec446c9f8b"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
