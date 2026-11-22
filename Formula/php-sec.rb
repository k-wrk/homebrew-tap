class PhpSec < Formula
  desc "PHP/PHP-FPM and Nginx Security Audit and Automated Remediation CLI"
  homepage ""
  url "https://github.com/k-wrk/php-sec/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2d04ab7ce56d9b3255dfd18689274cd01c37ec189b888a68972a2fd3d7ec95eb"
  license "PolyForm-Noncommercial-1.0.0"


  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "php-sec", shell_output("#{bin}/php-sec")
  end
end
