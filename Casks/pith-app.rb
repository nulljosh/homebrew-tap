cask "pith-app" do
  version "13.0.0"
  sha256 "2e98bbaf6a08217317a60c6c7f5d7d0054a6f4fc8564ca05d7f3827cb8febb28"

  url "https://github.com/nulljosh/pith/releases/download/v#{version}/Pith-mac.zip"
  name "Pith"
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"

  depends_on macos: ">= :ventura"

  app "Pith.app"

  zap trash: "~/Library/Preferences/com.nulljosh.pith.plist"
end
