class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "765294f005c061f04005bb7cc3dd86c7833e837b1a03a4a287fbc5a91db97b1f"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "d6b625efe9cd25f33fcdb8fa985a29a3408a6d6fef81820a3ba531b729cf511b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "d86f03db9d9b24183753d3eb772f1f6a1a282da7218580fa99b84f129bb212db"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.24.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "c406855bfc6f5c29024c1dba8c62a251d34ff3f4f041e1feaca51d853fe13ba8"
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
