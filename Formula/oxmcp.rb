class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.1/oxmcp-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "08b78693f52c324dde435ad89ae77c9f419e3e3ce36172094a15fcf3fd25e09d"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.1/oxmcp-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "531421d762dcc1d13c97bd8f434b59f3b003b9698ffe9a5bb3e7bd9da320331e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.1/oxmcp-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e004153a4a6fba0722047d3f682837701ee5bd78923d8a66b467a2f6f0d52384"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.5.1/oxmcp-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9539df0819eb8e549e3bce4e7625f3799b09a665cad320b345f44413f417ea12"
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
