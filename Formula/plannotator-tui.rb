class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "454855c5f92c28c64153b1ffa1e6c01010c925eefae1e1fdfb86cc05d19a344e"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "c4b1eab9cc5ae57489efb92cb2e4fe2d14ff5c7ca0f6685ea69fbd269d6c0044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "da004ae0c8301d65e97143e39343c80e443121bd2e045dfaf9533dd236aca214"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "8e723dc84827c14d01e5bc36feb78333d54322a71b7f0820b9ed3f69b2f91988"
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
