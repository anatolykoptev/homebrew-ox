class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.4/oxmcp-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "5d5bfb8f5d33d3e0996bf3c71307ec2bf9bf6bdbbd34e9102de3dfe4b61e76c9"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.4/oxmcp-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "8898becc18913516a5d646fda5083334cd6eb88cc5f4ac08118093d37c4ee9d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.4/oxmcp-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95b3777da165d7331c2085df115b8ae7ca7e7eab524509f04e43ce0837eb0818"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.4/oxmcp-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af86ff67f3d00ed571e57c5a077b7becc4b46bbbe844cb6ff386bf5ee83c4ae7"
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
