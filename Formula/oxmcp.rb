class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.2/oxmcp-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "ea5db400069325e183358c5103eb49d53927455f89533202e16daaff3acc2318"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.2/oxmcp-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "5dfe29a47ae03c6dbb3cf7ac97b76aad553973df8a4bdc525657370a41244f7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.2/oxmcp-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0db8f1f1c373bfcb9ea8c3e9850604e7371d7df7341f209dc906e6b0a3966214"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.2/oxmcp-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0737eec2e1ab5a2a6689a34df4f3250dad3d9ee336fa2eedfa1218b92b8823bc"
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
