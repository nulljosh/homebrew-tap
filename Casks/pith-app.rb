cask "pith-app" do
  version "12.0.0"
  sha256 "8340dd1fff5faa882b1d705c8b50fb8e36f182d6a346c3a928e37500bf53db13"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
