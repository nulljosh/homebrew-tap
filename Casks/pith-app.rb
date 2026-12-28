cask "pith-app" do
  version "19.0.0"
  sha256 "afdb36b494fb6c1f149fee2e00c3d561919d7d521ba9e1cab75b22537fa4bc85"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
