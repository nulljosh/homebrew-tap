cask "pith-app" do
  version "14.0.0"
  sha256 "ec9091003ab4366d08a728b79e0a7a5497c952010664b18e0b7304d562f32b68"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
