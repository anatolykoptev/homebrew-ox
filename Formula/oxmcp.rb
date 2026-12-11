class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.2/oxmcp-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "a5e8b3d216fbd5f662d13b225f096aa77fdd6f71fbcb1e33e35dae4883defbcd"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.2/oxmcp-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "3190189175bb4a86a75f7e145107373cee21c8c5080555b62e94925de1f9dab3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.2/oxmcp-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a9ab764da06e19872a1a111f0790a6cf34863730effbe6fadca85d3fd466a95"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.2/oxmcp-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88f9f4e9151bda754c6285ae6029a110a73e70b9280982e4fcf4b60271a12ce1"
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
