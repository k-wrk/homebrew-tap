class Faxina < Formula
  desc "TUI for safe project cleanup (verified git push + system trash)"
  homepage "https://github.com/k-wrk/faxina"
  url "https://github.com/k-wrk/faxina/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d1fae7ff0ae7dc8758d4c97ef97d376d50d552db695ada5c413548f2d81a78e6"
  license "MIT"

  depends_on "rust" => :build
  depends_on "git"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "faxina", shell_output("#{bin}/faxina")
  end
end
