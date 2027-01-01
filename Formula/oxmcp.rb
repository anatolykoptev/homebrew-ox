class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.4/oxmcp-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "e4a1e9cfa6f5e424dfa3650c5a4972cb50b8b25952cdb9ba8de0790637d1eecc"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.4/oxmcp-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "a3a21326a879cc723e31ec9b068b3d3dd0fef4215c4bed7c2fbafd2b52492396"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.4/oxmcp-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7dcbdff6613c72c73a946e5dd6bebbf3825d86409a1cb7842ccd0e9bee5755bd"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.4/oxmcp-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e3868671ae19a417b4d95de0eaaf5b1cc28138d8253723c2153caa512718fc7"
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
