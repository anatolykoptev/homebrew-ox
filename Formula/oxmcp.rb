class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.0/oxmcp-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3b26db8a38a8f79f1a0c3e8da6909811b4ab544a73f5626de9c4a41d74ff4002"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.0/oxmcp-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "47349f48ef65c827ebbb94ccd7966cbc1ad0eff5c5ecf04192467688c13cadb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.0/oxmcp-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2c8b93d352fda34938220246b7841c77d60052e667b7a279e4985407e994a3e"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.0/oxmcp-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6f6995ff61533e9562724d35306936e731e08ed0527f4e987534b26ae86843b"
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
