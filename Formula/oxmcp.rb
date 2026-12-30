class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.1/oxmcp-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "eb72b8dac9904ebf73218b930af62b86abb5abd2f0d1bef8aca5bb04579b7bc0"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.1/oxmcp-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "3da33fc719ad80000586fab56bf1a5feb5844ca37c5449861425bebc91260670"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.1/oxmcp-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e55810e7a89d923fbe637dc9a48bd2cb96f393792cd17ee91a633640a975c25"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.1/oxmcp-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf341f0848d85f270a237e7208d0c6f5592f22fce3b5df26dbd3b247d1a512ac"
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
