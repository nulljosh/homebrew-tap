cask "pith-app" do
  version "11.2.0"
  sha256 "2c34021fa654158c875cb6ec9c0d7600edbac6e877c8e3ea0af9a3fa62bcd997"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
