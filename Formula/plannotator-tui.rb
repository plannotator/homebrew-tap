class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.14.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "0923408228865aa202d163c17063f35a079a0cfeb188e3876c95725d82db44b0"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.14.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "5f5b7e3091a5c7e8b50adbedbf418a88890e88390370b1386e1c0f0a4b526605"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.14.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "7868db04c3afb243267915f7cc345ab7de5c838f324be2f9fc987de75d5dda54"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.14.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "ff8ad6f3dac0295a4f9cca057ed44f9694433101dba66bf245caffacf7f4172d"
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
