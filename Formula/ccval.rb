class Ccval < Formula
  desc "Validate commit messages against Conventional Commits rules"
  homepage "https://github.com/andrey-fomin/ccval"
  url "https://github.com/andrey-fomin/ccval/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "7ae7e1355d4bf6666c52c16d4617c6830409208b09ce8074d73de588a6745660"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    (testpath/"commit.txt").write("feat: add formula\n")
    system bin/"ccval", "--file", "commit.txt"
  end
end
