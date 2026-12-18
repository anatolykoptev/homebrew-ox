class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.5/oxmcp-0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "eee76fd4fc90d43e915af8025ad209b733f5994761b1037a71d129cba41c252f"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.5/oxmcp-0.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "c01022ba9d4e23bff7c48f09522a9ec10e8f313c91ac6d304066d3f1213c903e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.5/oxmcp-0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a0258731e901070b46af7929300863fa106ffcc968ccc189044c1234b23add87"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.5/oxmcp-0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4bf0c212cc574ef17ead7a13394f96ac917b7bdeb33ba70297483ae45ce59e7"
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
