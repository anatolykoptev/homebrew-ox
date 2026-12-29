class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.5/oxmcp-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "1f5d8731b1228137206f9a869118371a4ead4aead96739a9d574bd1146b5f614"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.5/oxmcp-0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "b2848b8aa5d13c88d29b983c7bef0ad0acf8841b1193bc96fe0be3e8aa5d9f6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.5/oxmcp-0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "207b412c7eada837e1b962a4f69d4e0f01128d607110a6d9dc691e7bb76d3968"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.5/oxmcp-0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc80012a0b711a4053288ee5dbc9d2092ff5328d550dee763f8eb0476504069b"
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
