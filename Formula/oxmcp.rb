class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.3/oxmcp-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "3b63bf930bee1918e389cf378f599f29985eaec9ed51dd27f75f865eacbecc33"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.3/oxmcp-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "52f514e2c739606bd5d629f1ec6a68e57901bd32f194d0854db76bba2337a362"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.3/oxmcp-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ac055e6eb62cc74840d440f57bbee40754538ebb3ddb2d676d3b977c8531f4d"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.3/oxmcp-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "419a267bd17c2ada60dcce90f2fbe1801a8fad76d341476ba4fbc3e0b8d7c6e2"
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
