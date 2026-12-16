class Tappub < Formula
  desc "Agnostic CLI to publish and update Homebrew Tap formulas automatically"
  homepage "https://github.com/k-wrk/tappub"
  url "https://github.com/k-wrk/tappub/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "678899afd60e2b4b0b74f81b04d76b62b2b5f86f76b2afa4743d498be3d89cd3"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "tappub", shell_output("#{bin}/tappub")
  end
end
