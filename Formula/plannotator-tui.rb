class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "ae49f6e76a5a8c43f99c76aa6165fe7fa3048344e9341f1022f4135cef13531b"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "7c009a3fb96dc5ce36f064164a4a17a60644e9260c6a27717335d55f7413973c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "44ca51a08e7e6cd6a5d01a17713aaa7ca99bbead91711d25bcf84c2be2374816"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.21.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "6a83377ce13f315cabc38528e5f7e59e793bd1545bd8a150678506353e35341d"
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
