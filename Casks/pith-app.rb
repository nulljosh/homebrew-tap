cask "pith-app" do
  version "17.0.0"
  sha256 "6ea8ed920035a8e92938d39647b3e79b2f3e6ae4b4ac8e95a04282f5f0e5093c"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
