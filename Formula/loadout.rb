class Loadout < Formula
  include Language::Python::Virtualenv

  desc "Share coding-agent configuration across projects and agents"
  homepage "https://loadoutai.dev"
  url "https://github.com/nielsmadan/loadout/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "5eda54afcd04f4e0e29fc8bae834b645c72ddcf34202766556c28e35eabd5033"
  license "MIT"
  head "https://github.com/nielsmadan/loadout.git", branch: "main"

  depends_on "python@3.13"
  uses_from_macos "git"

  resource "shtab" do
    url "https://files.pythonhosted.org/packages/71/00/7c5fad5dd716e8538865d10a82b56f877efc9005ab31afdb7a9b5b6ed04f/shtab-1.14.2.tar.gz"
    sha256 "6e08308e8506a01c94aae409315c3267db9a070c479c911f0f8b3c4eb4ffaa4d"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/c9/85/4a7c68111c057a6498f5bc721ef93b388b420bb31d7020759f18a5f0c2ec/tomlkit-0.15.3.tar.gz"
    sha256 "b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "loadout", shell_output("#{bin}/loadout --help")
    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    # Homebrew points HOME at testpath, and loadout refuses to create a migration
    # repository at HOME itself, so the project needs its own directory.
    project = testpath/"project"
    project.mkpath
    system bin/"loadout", "init", "project", "--root", project, "--harness", "claude",
           "--harness", "codex", "--yes"
    system bin/"loadout", "kit", "add", "backend", "--vendored", "--root", project
    system bin/"loadout", "sync", "--root", project
    system bin/"loadout", "check", "--root", project
    instructions = (project/"loadout/kits/backend/instructions.md").read.strip
    assert_match instructions, (project/"AGENTS.md").read
    assert_match "@AGENTS.md", (project/"CLAUDE.md").read
  end
end
