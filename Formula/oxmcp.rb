class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.4/oxmcp-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "3a679380cead2035674c63a1fd4a7c7198afd7d5e0f99a50ccf541bcb520209c"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.4/oxmcp-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "3deed2ca7fa52ea6f8679c5916827b1365610f0d5474bf52a8b5451340b89ebb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.4/oxmcp-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fff3257982b9a4c740dde69ba5781c2362b74b320dcabef271d54fafc3e5593a"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.4/oxmcp-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98035000d2539614b32dc5543b91817da8035b2d7ee20e71f01746d474e0b026"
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
