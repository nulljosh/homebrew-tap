class Pith < Formula
  desc "Lossless compressor that works from the middle outward"
  homepage "https://pith.jaybulb.com"
  url "https://github.com/nulljosh/pith/archive/refs/tags/v20.1.0.tar.gz"
  sha256 "9d4f7348c54a3d00c5137162967f0ecdd0dabe539ff4461d29a3fca63bd2971e"
  license "Apache-2.0"
  head "https://github.com/nulljosh/pith.git", branch: "main"

  uses_from_macos "zlib"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pith --version")
    (testpath/"in").write "start in the middle and walk out both ways\n" * 500
    system bin/"pith", "c", "in", "packed"
    system bin/"pith", "d", "packed", "out"
    assert_equal (testpath/"in").read, (testpath/"out").read
    assert_operator (testpath/"packed").size, :<, 500
  end
end
