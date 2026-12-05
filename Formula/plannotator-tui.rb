class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.19.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "10bea5acaa98e1d538b3807c2b959884506941c43c1e7cd57248f2f31c3bddda"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.19.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "e06ab6c09de5bed446187eb32c201d0d4e7b79143f849dd5413db5ea2a1f1b17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.19.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "656dc39dc86765e1a695bb4b23602f5cfcb252a1d57fc5a7b6954e89a3b377c7"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.19.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "d2a829154bd9d1d537e6e834c094563d7d2c3ec03497c32c4d0535d0631cfb74"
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
