class PlankLang < Formula
  desc "Small compiled language, written in itself"
  homepage "https://plank.jaybulb.com"
  url "https://github.com/nulljosh/plank/releases/download/v16.0.0/plank-16.0.0.tar.gz"
  sha256 "b112a121edca9b77a8530edd6383926c65cc6b87d054ff8dfcd77cb69ed6cea7"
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
