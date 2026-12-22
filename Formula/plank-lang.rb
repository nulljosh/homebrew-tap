class PlankLang < Formula
  desc "Small compiled language, written in itself"
  homepage "https://plank.jaybulb.com"
  url "https://github.com/nulljosh/plank/releases/download/v18.0.0/plank-18.0.0.tar.gz"
  sha256 "be4db73a7f7ea7f8b77cdf91fd2001d2be5624d899323414c54615649a1fefc2"
  license "MIT"

  # clang builds Plank, and Plank uses it to build your programs; macOS has it already
  on_linux do
    depends_on "llvm"
  end

  conflicts_with "plank", because: "both install a plank binary; this one is the language"

  def install
    system "make"
    bin.install "plank"
  end

  test do
    (testpath/"hi.pk").write "fn main() {\n  print(\"hi\")\n}\n"
    assert_equal "hi\n", shell_output("#{bin}/plank run #{testpath}/hi.pk")
  end
end
