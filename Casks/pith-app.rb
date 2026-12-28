cask "pith-app" do
  version "18.0.0"
  sha256 "aab7fdafbdb96cad2c948c2fbc4fac9d34c9ccaa9bbc17bb797d522505bb9789"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
