class Faxina < Formula
  desc "TUI for safe project cleanup (verified git push + system trash)"
  homepage "https://github.com/k-wrk/faxina"
  url "https://github.com/k-wrk/faxina/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "28ca9f43bb90b82981ac4900daee349138f5284c6a75f9dd11e8945d83722b9d"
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
