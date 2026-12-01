class Serena < Formula
  desc "Command-line interface for Serena: tasks, notes, goals, routines, reminders"
  homepage "https://withserena.ai"
  url "https://registry.npmjs.org/@serena-ai/cli/-/cli-0.1.0.tgz"
  sha256 "7d605d474151d5333574f3f7e3cc27ab946aa5b3277287977da299d6321fc7f5"
  license "MIT"

  depends_on "node"

  def install
    # v1 installs from the npm tarball because no prebuilt standalone binaries
    # are attached to a release yet. Once a release publishes per-platform
    # binaries, replace this with a binary formula that has no Node dependency.
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/serena --version")
  end
end
