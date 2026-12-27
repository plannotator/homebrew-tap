class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "a5e82fd428f89e15e3945bedf94eeb54c1dcb84c6dc9a829aa3d82e6059d3333"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "31c7b90f82a2a28df097e0901ad7f073b18664d2f974f38ab1a32ae44ab772ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "1c4b8c08ebef5809a2689c48215929bac3afaaf14c614413da00a7675a506a0b"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.26.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "902b70a97579f4f45962513016f8de8ac1e705a752436f94dc43561b54a6b1ff"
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
