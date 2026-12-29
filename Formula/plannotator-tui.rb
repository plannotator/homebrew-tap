class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "9d520db86f515de68550741200c8b6ffb1bd241d896a6140b6b1a35854c67d58"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "38da6640bf01cc7e1a1a4bcbd0033bdb51e266e0850c04c6193dbce5f8df2f33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "bdb9b14aa68776f64a69710fadf216b1bbd4d1808db75314a3b234cbb667a9ca"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "e912d90f525b4b7587c5a2270d59fe365f26f28b20cc9284660cc994b4903dbc"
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
