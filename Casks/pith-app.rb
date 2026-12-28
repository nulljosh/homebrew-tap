cask "pith-app" do
  version "20.0.0"
  sha256 "4e316fa4b1ff9f5fbe7b74b9047faaa1909b2eec25d2e14fe2537b347da17eb5"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
