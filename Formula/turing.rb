class Turing < Formula
  desc "Samantha, a small AI that lives on your computer and asks first"
  homepage "https://turing.jaybulb.com"
  url "https://github.com/nulljosh/turing/archive/refs/tags/v10.32.0.tar.gz"
  sha256 "6bef1b94297f6f207efaaa10ace6582d5dd83de79be08f5b9e446b8c6e87c5db"
  license "Apache-2.0"
  head "https://github.com/nulljosh/turing.git", branch: "main"

  depends_on "python@3.12"

  # the model that picks a tool (the 1.5B, 861 MB; Homebrew's own computers all have the 4 GB it wants)
  resource "model" do
    url "https://github.com/nulljosh/turing/releases/download/portable/samantha-hands-1.5b.gguf"
    sha256 "ba9cb9300202e8b58c00ab021b4dd99bf067b001f966fd0040c651f1d621b15b"
  end

  def install
    libexec.install "app", "brand", "docs", "install", "scripts", "web", "gui", "VERSION"
    chmod 0755, libexec/"install/samantha"
    resource("model").stage { (libexec/"models").install Dir["*.gguf"].first => "samantha-hands.gguf" }
    bin.install_symlink libexec/"install/samantha"
  end

  # after the install, so Homebrew leaves the ready-made libraries inside it alone
  post_install_steps do
    run "opt/python@3.12/bin/python3.12", args: ["-m", "venv", "{{libexec}}/.venv"], base: :homebrew_prefix
    run ".venv/bin/python", args: ["-m", "pip", "install", "--quiet", "--prefer-binary", "llama-cpp-python",
                                   "--extra-index-url", "https://abetlen.github.io/llama-cpp-python/whl/cpu"], base: :libexec
  end

  def caveats
    "Start her with: samantha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/samantha --version")
    ENV["SAMANTHA_NO_LLM"] = "1"
    assert_match "in Tokyo", pipe_output(bin/"samantha", "what time is it in tokyo\nexit\n")
  end
end
