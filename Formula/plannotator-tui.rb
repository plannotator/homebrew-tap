class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "3f1db6d7547e14aed6d86695f48556412d4fb3ff212399946ca3c310a164a734"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "39ac8c87ae3bd6fe264ef28454ed2bcd6d0c95192b62fec354810599a455f5a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "4d435feacb5948c99c669f7799b72a1f1ac88cef65879e114b6a09a5b16a5cea"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "ff921923e754fffbb625d610e5c77b48818a26a288fce65111bb6720a88e8053"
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
