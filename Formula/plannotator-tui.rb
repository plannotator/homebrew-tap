class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.25.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "dc271b39799bdbb9819226d1c17fc96c9b7db12ce4d679b53dddf94ddea6868c"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.25.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "c6216fcf262f0eb40ecc5aeb52dfc993cdcc29a576e69d44123a8cd675183e46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.25.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "cd4674abc6c20017c117d8d01589e6d9783b2a76431103cf42bd728f21c35234"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.25.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "397ca4c6c3197a438e1c3bda49f2985dcf82323c14367dd6fca8cfb70e9e769e"
    end
  end

  def install
    # The release asset is a bare binary, so exactly one
    # plannotator-tui-<target> file is staged for this platform.
    bin.install Dir["plannotator-tui-*"].fetch(0) => "plannotator-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plannotator-tui --version")
  end
end
