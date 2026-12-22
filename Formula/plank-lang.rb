class PlankLang < Formula
  desc "Small compiled language, written in itself"
  homepage "https://plank.jaybulb.com"
  url "https://github.com/nulljosh/plank/releases/download/v14.0.0/plank-14.0.0.tar.gz"
  sha256 "251784b8c1b6f1e22aa8867b0cb54ce5a9c0f21b8b11ce5b394a24f52168e83c"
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
