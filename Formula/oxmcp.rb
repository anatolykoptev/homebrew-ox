class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.3/oxmcp-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "9eea6253e5355de8a9043e7657e0f28f9959ebac9b31bd03727dd608c3b0c253"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.3/oxmcp-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "c68dc9fe49047fa731e94bf4026900bf6c0d9c843faa470ee8cdcd4b4214931c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.3/oxmcp-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f381669ab74dfe5642026fa69b54bfa1e3e00dc8fd71070f652f7ff3cb47f009"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.3/oxmcp-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e72f79608f2ca0661aee5e37da8fc3729e67d4dcfb5a40f281cf996e5e38eba4"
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
