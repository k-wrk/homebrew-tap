class Konvey < Formula
  desc "Fast, stack-agnostic native TUI/CLI for deploying Docker applications over SSH"
  homepage "https://github.com/k-wrk/Konvey"
  url "https://github.com/k-wrk/Konvey/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "745dd6f7f3cdc4eddba2c7d017e38011f08fecf04f5420712149b8e1b391c512"
  license "Apache-2.0"

  depends_on "openjdk" => :build

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match "konvey", shell_output("#{bin}/konvey --help")
  end
end
