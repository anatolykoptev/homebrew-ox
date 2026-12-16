class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.3/oxmcp-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "54fdb76925c5c192c4dea8bd5affcbff4df244fa98bca5a557aa406d82c65cfc"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.3/oxmcp-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "54c2bd9cb6bc6c984edc6009509ed6fc066e0f591c6c53b3354f0a2f348fd1c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.3/oxmcp-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd08c6918aa937ec0d392623f5c43bfa56b908ef4b5d74641f8e6d32328eeae8"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.3/oxmcp-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce0fe19047419b3d2d03357418989b79cd665be378a995f9ffb50e658b06310b"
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
