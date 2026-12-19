class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.7/oxmcp-0.4.7-aarch64-apple-darwin.tar.gz"
      sha256 "a19abbd71c78079a7b42adefa71354e855f916b903be85da90c8fe07cb9ad2e2"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.7/oxmcp-0.4.7-x86_64-apple-darwin.tar.gz"
      sha256 "3b3583805f325cc3f7e444651d93731ea8df99c285847d5b4d8b3ede8b59fe04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.7/oxmcp-0.4.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9409415749dca9a3a36cae37187805811e73205bf8928c6c3d7d69adff28a8b1"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.4.7/oxmcp-0.4.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12f3bde1d92a6a4ef14cea6fc1880ebefa5ae732dc2ddb76b61bbbe71c8d3dec"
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
