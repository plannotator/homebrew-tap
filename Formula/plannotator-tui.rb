class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "6d6bd756da418bfb1ea6cf642c8bbcaff4e0947f3d8d1572b7f1ed5d7ad680ee"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "904bd6f72ad3a8cca5bf150a64334d5fa90f34673edc19180f0c96eb3226b5c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "44943757950425c05495730523dce51a3cf1921a0264c01b6f0e1e009370d310"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.13.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "f547d49261b51f03e213d767a75804fc83aee84a50e84649cdff0c4222ab11ad"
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
