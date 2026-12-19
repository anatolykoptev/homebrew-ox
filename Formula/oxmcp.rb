class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.6/oxmcp-0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "80620c20d0ef53fb04adae03259d2e2d0f4fd65d4b07c34bebad526f85cef25c"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.6/oxmcp-0.4.6-x86_64-apple-darwin.tar.gz"
      sha256 "09d734a35d30b6c2aa1f9e392f01df8d63d2e99fb8bcc9e3b2d2e93d137c354e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.6/oxmcp-0.4.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b1882c45669c55ca3d0f394a4f0c84faa539bfe2c3d6b0fed26e2fe671c39a2"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.6/oxmcp-0.4.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42e5dd7394f61aa04601cd131cd1cb8a8efde74eb5d4ba3fe59acddaccc9e166"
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
