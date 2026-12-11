class Splashdown < Formula
  include Language::Python::Virtualenv

  desc "Per-checkout resource provisioner: sims, ports, env templates for git worktrees"
  homepage "https://github.com/nielsmadan/splashdown"
  url "https://github.com/nielsmadan/splashdown/archive/refs/tags/v0.18.1.tar.gz"
  sha256 "b5cd5bcd38227774d1aa771d1e970f10d9a52bb510e8a8748278c70869607ddf"
  license "MIT"
  head "https://github.com/nielsmadan/splashdown.git", branch: "main"

  depends_on "python@3.13"

  resource "argcomplete" do
    url "https://files.pythonhosted.org/packages/19/0d/ca63f1b8b706c70590d0a4acc9c3c94ea8ed4dd9c83b4f7af195868abe76/argcomplete-3.8.0.tar.gz"
    sha256 "0114d634013e11ac92cc329b3a7d886c3506e98ddc7bb23c99b1782aacc8b8bd"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/94/96/e07752635b98536177fa1f37671c8f3cdde2e724c6bcf6034b2cfb571565/tomlkit-0.15.1.tar.gz"
    sha256 "e25bbf38843005246210a12982776f27f99cb9be67160e14434d0c0d21ee1e97"
  end

  resource "pyflyrail" do
    url "https://files.pythonhosted.org/packages/5f/2d/58ca9d2c665cdc8e623f71abdbe70e9a6f0490b9cbef344726c9f857540d/pyflyrail-0.4.0.tar.gz"
    sha256 "94ed0dc3a837b0cf031a85d443df929f956ce187122536b32a08ef31e2ae993a"
  end

  def install
    venv = virtualenv_create(libexec, "python3.13")
    resource("argcomplete").stage { venv.pip_install Pathname.pwd }
    resource("tomlkit").stage { venv.pip_install Pathname.pwd }
    resource("pyflyrail").stage { venv.pip_install Pathname.pwd }
    venv.pip_install_and_link buildpath
    generate_completions_from_executable(
      libexec/"bin/register-python-argcomplete", "splash",
      shell_parameter_format: :arg, base_name: "splash", shells: [:bash, :zsh]
    )
  end

  test do
    assert_match "splashdown #{version}", shell_output("#{bin}/splash --version")
    Dir.chdir(testpath) do
      ENV["XDG_STATE_HOME"] = (testpath/"state").to_s
      system "git", "init", "-q"
      system bin/"splash", "init", "--loader", "none"
      assert_predicate testpath/"splashdown.toml", :exist?
      system bin/"splash", "ai", "status"
    end
  end
end
