class Splashdown < Formula
  include Language::Python::Virtualenv

  desc "Per-checkout resource provisioner: sims, ports, env templates for git worktrees"
  homepage "https://github.com/nielsmadan/splashdown"
  url "https://github.com/nielsmadan/splashdown/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "c952f660c7eac5ef8c199ed5079db9b4aa6e405f1060fe4af2ec139b8efa6b42"
  license "MIT"
  head "https://github.com/nielsmadan/splashdown.git", branch: "main"

  depends_on "python@3.13"

  resource "argcomplete" do
    url "https://files.pythonhosted.org/packages/5b/cb/cfe53c9a30fdd57bc0bf69b8b25cf3f7b136e871ea381282cf8a77c3da3d/argcomplete-3.9.1.tar.gz"
    sha256 "d69812b827ca8e5fb8fdac2c2732660f23bc5aa79ff2311379ae4d0c547abbe0"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/94/96/e07752635b98536177fa1f37671c8f3cdde2e724c6bcf6034b2cfb571565/tomlkit-0.15.1.tar.gz"
    sha256 "e25bbf38843005246210a12982776f27f99cb9be67160e14434d0c0d21ee1e97"
  end

  resource "pyflyrail" do
    url "https://files.pythonhosted.org/packages/77/e1/78b3b4a17ba5fff46c182c1f51bfa24e900954732268edb1168cd6f9f188/pyflyrail-0.6.0.tar.gz"
    sha256 "013d531ea9266422e624b844de1d45140782818e03466051d051d031d1c6a780"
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
