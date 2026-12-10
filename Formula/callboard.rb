class Callboard < Formula
  include Language::Python::Virtualenv

  desc "Chat, mail and pings between coding agents, rung through bellhop"
  homepage "https://github.com/nielsmadan/callboard"
  url "https://github.com/nielsmadan/callboard/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "421a990a372fe8f052e5959e9c09881539601518a53e006de21ad86702c64354"
  license "MIT"
  head "https://github.com/nielsmadan/callboard.git", branch: "main"

  depends_on "nielsmadan/tap/bellhop"
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "callboard #{version}", shell_output("#{bin}/callboard --version").strip
    assert_match "join callboard as a handle", shell_output("#{bin}/callboard --help")
  end
end
