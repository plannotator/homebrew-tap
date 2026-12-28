class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "1e1ece4223beca4330169449dd3570506d5870e5c13d03ea78a5afe960420c72"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "dd5b01282d60c23c8c1fbd7f780e13bdaa8fa06f61d817e258bc9cb66c5e0557"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "9a2ebd02d4ee6ae055e5d528e0130fb07a94e8947188af83e5768961f2d40a96"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.27.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "4ef85cb1ffcd05090cb502bdf7f44aa0ce8fb4efe125af8d17e60d3423674353"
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
