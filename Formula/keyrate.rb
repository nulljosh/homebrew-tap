class Keyrate < Formula
  desc "Typing test in the terminal that shows which keys you miss"
  homepage "https://keyrate.jaybulb.com"
  url "https://github.com/nulljosh/keyrate/archive/refs/tags/v2.5.1.tar.gz"
  sha256 "c1c155552d81404780c95f21ecda88769c37b3bded8db8215eeaeed26617a314"
  license "Apache-2.0"
  head "https://github.com/nulljosh/keyrate.git", branch: "main"

  # Built from source with Swift: the Xcode toolchain on macOS, swift on Linux.
  on_macos do
    depends_on xcode: ["15.0", :build]
  end
  on_linux do
    depends_on "swift" => :build
  end

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--package-path", "tui"
    bin.install "tui/.build/release/keyrate-tui" => "keyrate"
  end

  test do
    assert_match "all checks passed", shell_output("#{bin}/keyrate --check")
  end
end
