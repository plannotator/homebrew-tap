class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "bf37ef58648de4995102b0ba1e58b395a6f805e3942ce7bec0c8d619ef07a52b"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "e914c1260b877199f3dcecc661baf495b2323eee46a31b7d3834cc214b8cbd5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "937a0041ce5a437bf78d2d6e008f3ccb3c4ab57feff9c0ff72227c001166ae3d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "17a73c8d5e552508b39b8a97c90c9c4c04bf8e6c0fb9707660fbf070799679b2"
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
