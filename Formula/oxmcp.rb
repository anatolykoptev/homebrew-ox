class Oxmcp < Formula
  desc "Mount MCP servers as a read-only filesystem: tools run as shell commands"
  homepage "https://github.com/anatolykoptev/oxmcp"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.0/oxmcp-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "1380d12be3ac17c36e3973ffef6819518f0ceb25f14af648fc88c259df3c6bc4"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.0/oxmcp-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "69b3ef761a59c61c6e66836d053ed3f4aff54b34cbff294a1df8a0d1684fe2b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.0/oxmcp-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "602996d730b70e0244f0132e030969711fe13618611cab1eb717eabb134791b9"
    end
    on_intel do
      url "https://github.com/anatolykoptev/oxmcp/releases/download/v0.6.0/oxmcp-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81e3a30e23ef5dc134b1bf2252519914cbb617f3dc3bd8305b175efc6e0ab4ec"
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
