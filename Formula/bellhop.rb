class Bellhop < Formula
  include Language::Python::Virtualenv

  desc "Deliver a message into a running coding-agent session"
  homepage "https://github.com/nielsmadan/bellhop"
  url "https://github.com/nielsmadan/bellhop/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "328536ec1724b2b09e708a65a09d2358cc4298c48bcec5515b5aea6f0d2fbcd0"
  license "MIT"
  head "https://github.com/nielsmadan/bellhop.git", branch: "main"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "bellhop #{version}", shell_output("#{bin}/bellhop --version").strip
    system bin/"bellhop", "integration", "export", "skill", "--to", testpath/"skills"
    assert_path_exists testpath/"skills/bellhop/SKILL.md"
    system bin/"bellhop", "integration", "export", "pi", "--to", testpath/"extensions"
    assert_path_exists testpath/"extensions/bellhop.ts"
  end
end
