class ClaudeRc < Formula
  desc "Menu bar app that keeps Claude Code Remote Control running for your folders"
  homepage "https://github.com/bradreelee/claude-rc-bar"
  url "https://github.com/bradreelee/claude-rc-bar/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "fb3bab36215a524b625f6e1c4d30227af799350870c84d530271b97812235d20"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    system "./build.sh", "--no-install"
    prefix.install "Claude RC.app"
  end

  def caveats
    <<~EOS
      Start Claude RC once (it lives in your menu bar):
        open "#{opt_prefix}/Claude RC.app"

      From then on it starts at login, and it links itself into
      ~/Applications so you can find it in Spotlight and Launchpad.

      After `brew upgrade claude-rc`, quit and reopen the app.
    EOS
  end

  test do
    assert_predicate prefix/"Claude RC.app/Contents/MacOS/ClaudeRC", :executable?
  end
end
