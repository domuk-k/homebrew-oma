class Oma < Formula
  desc "Open Managed Agents - self-hosted agent platform"
  homepage "https://github.com/domuk-k/open-managed-agents"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/domuk-k/open-managed-agents/releases/download/v0.1.0/oma_0.1.0_darwin_arm64.tar.gz"
      sha256 "b454b8f4cce1db2f7dac76f73a6c0c14970bb256d372b06b81a2f202cbe8b6cf"
    end
  end

  def install
    bin.install "oma"
  end

  test do
    assert_match "OMA", shell_output("#{bin}/oma version")
  end
end
