class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.0/oxmcp-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "22572942384149459cd104a4f762fa9ba138e339ea5200459db3d4e7f08292e5"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.0/oxmcp-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "a48a4012f3776a1e110727eadfc5ab20c8ab4e15ecd5c9d16e0a497e635bfff9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.0/oxmcp-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73b8fb531ac9fb2a48101c56930c0b48e3cb16234fdcb545acbf725b0cc265ba"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.0/oxmcp-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f2d0eb246b1741265f1fc6b733898cb4afadec124971859f67386ab1a893a0f"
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
