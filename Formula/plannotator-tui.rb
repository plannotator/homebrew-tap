class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "ff9b1c13a8b3c6c9822e8547276878c9fe911dd2a82cb6501f60f158dc27d019"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "f96ef7cf343eecec67bf802ba9c7cf233ffbe5fffd818dc01099415db48c2336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "b457f3230faca13acdfe9c35f6fea6db9f1ff61d7bac18ddf8582f26a48d7537"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "d23ee787a78ab8a8f54bf62e603a6021ac9ee489ef541dbf6d9c0f7e6418b166"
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
