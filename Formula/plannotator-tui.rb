class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.16.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "6c486623c66ec6a660dcd98bed4b87add5a51a4c03823391f1c2ee7f570ce5c6"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.16.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "5c1a388aa0328d9c671b5c417493990b79e7513088ba205698a60f2248635edd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.16.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "996a2cbf590c51c42bd79d886a6e86fbef98f6218313ebd7f74d1b2c5d87c54d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.16.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "d3291f24a8e8a77ecaf3ea64d9e869c5f1430790bb12ada6bec9e1b455fe93ef"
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
