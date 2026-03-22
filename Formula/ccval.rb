class Ccval < Formula
  desc "Validate commit messages against Conventional Commits rules"
  homepage "https://github.com/andrey-fomin/ccval"
  url "https://github.com/andrey-fomin/ccval/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "2ad50a13b60308e27f894b1a812714089ea1fba36d2bfc90d5270d762a023b0b"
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
