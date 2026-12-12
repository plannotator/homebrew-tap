class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.23.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "f7565241f7ec04f49d51737660d8f947dd27f8eef95fdbfda0be0e841a813b44"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.23.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "be059e6327b8cbfbff7f657b296e7bc2b9e012483b54423c514ab21a1685b943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.23.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "f3fbac6c6330eb2f96817a8196c139f750d42d8e9e88d00928647c31a0ea6b7d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.23.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "af1d5bce5e872648e730bb375151690fb01ecba3199a42f8d2bfd3f6c5167506"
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
