cask "pith-app" do
  version "15.0.0"
  sha256 "5a4104cae9c770b8be42681fe0acefec7c3eba3e14ef351abc392dc166e0f16c"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
