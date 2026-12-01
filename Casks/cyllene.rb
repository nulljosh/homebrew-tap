cask "cyllene" do
  version "10.10.0"
  sha256 "b82efac29b82a710d365da0a8eae00974dacde9d651255abbb25950e3272915f"

  url "https://github.com/nulljosh/cyllene/releases/download/v#{version}/Cyllene.dmg"
  name "Cyllene"
  desc "Native Mac app for App Store Connect"
  homepage "https://cyllene.jaybulb.com"

  depends_on macos: ">= :sonoma"
  depends_on formula: "asc"

  app "Cyllene.app"

  zap trash: [
    "~/Library/Caches/com.nulljosh.hermes",
    "~/Library/Preferences/com.nulljosh.hermes.plist",
  ]
end
