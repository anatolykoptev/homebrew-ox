class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.1/oxmcp-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "3547c9a846f3ccc8f1cf99b4521570d1757a0f0712ecdc037b1d4c35b39ec4f3"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.1/oxmcp-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "b71ad7c6f8304f4f513c16cf82186ecded2e7fa0ef1d271e22fe00da0d91518b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.1/oxmcp-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6efaa682e7958a39a0f3a902eff5a4bd554b9ff047a7180365cbbee72e4423b"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.1/oxmcp-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "972d9fe81844806ca78396ea220f9e3a8f5a3f6f791761a0714b02b13b1d253e"
    end
  end

  def install
    bin.install "oxmcp", "oxmcp-tool"
    doc.install "NOTICE", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxmcp --version")
  end
end
