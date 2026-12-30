class PlankLang < Formula
  desc "Small compiled language, written in itself"
  homepage "https://plank.jaybulb.com"
  url "https://github.com/nulljosh/plank/releases/download/v3.0.0/plank-3.0.0.tar.gz"
  sha256 "7e0a111a62dd1b046662df55deeb3a9c341325a09af172c64ea8765fceb09b28"
  license "MIT"
  version_scheme 1  # 3.0.0 is newer than the 70.0.0 before it: the numbers were brought down once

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
