class Vortexmq < Formula
  desc "Self-hosted HTTP Push Task Queue & Cron Scheduler"
  homepage "https://github.com/k-wrk/VortexMQ"
  url "https://github.com/k-wrk/VortexMQ/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "663fc57fbbfd4c0dd8932c3fbb0307a5a501e876590f472aad0863b03691a7de"
  license "Apache-2.0"


  def install
    bin.install "vortexmq"
  end

  test do
    assert_match "vortexmq", shell_output("#{bin}/vortexmq --help")
  end
end
