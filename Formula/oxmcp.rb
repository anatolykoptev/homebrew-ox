class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.2/oxmcp-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "03ba1cc70898ad5fb1f89aa1d9d5e0b8b1a1b8d84069550164ae6b92c7424ea7"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.2/oxmcp-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "df37b498652a5129d3bdd4c424af98959387f3899eb9ce37706803784992ef7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.2/oxmcp-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31d204e69c5dd25c1f6fc84c43c393527c6da57248dafde6fc2febf975f8eca3"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.2/oxmcp-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dff531a72ffe0ecda680121f3f98d43fa6efdc875c88af05d7e7a6979dbb9b5"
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
