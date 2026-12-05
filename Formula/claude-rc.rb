class ClaudeRc < Formula
  desc "Menu bar app that keeps Claude Code Remote Control running for your folders"
  homepage "https://github.com/bradreelee/claude-rc-bar"
  url "https://github.com/bradreelee/claude-rc-bar/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4548b4bdbc5794d6ef2c5667a301fa0adfc5e5ad83c874a880d112675cd4ef90"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    system "./build.sh", "--no-install"
    prefix.install "Claude RC.app"
  end

  def caveats
    <<~EOS
      Start Claude RC (it lives in your menu bar):
        open "#{opt_prefix}/Claude RC.app"

      To find it in Spotlight and Launchpad:
        ln -sf "#{opt_prefix}/Claude RC.app" ~/Applications/

      After `brew upgrade claude-rc`, quit and reopen the app.
    EOS
  end

  test do
    assert_predicate prefix/"Claude RC.app/Contents/MacOS/ClaudeRC", :executable?
  end
end
