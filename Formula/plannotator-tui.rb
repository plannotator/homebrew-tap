class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.22.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "f912712219f8e9176b69334db76af72def5f5830f209d848bb5f48a2c9c75b79"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.22.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "14480139475744fd2f1e5f746dc0e4abcd0467042f54718b32b40397877d39ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.22.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "684da392eca868ac55e7df5fd15bea538b681ccf1f8d4abf8cc264a66c1a3e3d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.22.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "4b5a18f548d198caae80aa13c00b4802c0c2c0d1d7b1628c7afc2a5bbbb895d8"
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
