class Vortexmq < Formula
  desc "Self-hosted HTTP Push Task Queue & Cron Scheduler"
  homepage "https://github.com/k-wrk/VortexMQ"
  url "https://github.com/k-wrk/VortexMQ/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "d797bd25004b4e56cf09d6649f4f1310e8b0216a9ad8f36e3d17183811bd44c8"
  license "Apache-2.0"


  def install
    bin.install "vortexmq"
  end

  test do
    assert_match "vortexmq", shell_output("#{bin}/vortexmq --help")
  end
end
