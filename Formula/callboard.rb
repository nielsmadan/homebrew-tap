class Callboard < Formula
  include Language::Python::Virtualenv

  desc "Chat, mail and pings between coding agents, rung through bellhop"
  homepage "https://github.com/nielsmadan/callboard"
  url "https://github.com/nielsmadan/callboard/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "9e44e5334f92693287f2714fd4bf97780d3744b12f5c38b13f6f7e497cb0ebcf"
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
