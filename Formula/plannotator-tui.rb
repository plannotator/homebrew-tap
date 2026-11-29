class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "5a66b6aed23f1575b789571a9d1772a69fb7a8914ee208be07358c1887492614"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "b641d769eac3f965925efe3638d7fb6b6b179d0daff99da87383fc4114b618d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "4abcab82a80877e7a0357f4916f2fdd95a987e4021034fce4a948e4436592038"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "53f70740e1670165373c85e943e14d02541aab9f596c447310d9f3dde310686d"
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
