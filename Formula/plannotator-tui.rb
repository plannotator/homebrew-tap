class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "70409567ac6bd7c51753e07424b24f5af6962cde69e3eaab475b1ac169f6d4f1"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "1478d5c7bba8b0d81818129f4a8b39c9b79a6acff0a10857d1c981839cbd92a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "87dd0fed103415979488d6e16dc69e8ec84fb9f1e103567c5a3f2f2cbf6ed798"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.18.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "cb08c0d1df8e3ff17edca2b5693eda25015e195432778071147ac84c53edbada"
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
