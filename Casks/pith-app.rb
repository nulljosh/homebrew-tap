cask "pith-app" do
  version "20.1.0"
  sha256 "3f50502c61861020c9918f6b16abfa3bace5fed93b6fa61d5aff4f1cbb5bc80f"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
