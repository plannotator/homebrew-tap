class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.1/plannotator-tui-aarch64-apple-darwin"
      sha256 "d39ae7f78074b714d326d75d1b53a957d9eb773cbfe08cea893a769607662753"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.1/plannotator-tui-x86_64-apple-darwin"
      sha256 "477e099cac6b86637f4e394215dc98c107adaadd77c773441020c718dbfca514"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.1/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "4c9d7b4a209197720cc7a3f2a7c5dd2780cfdede18b6a76f4027269cd9fd072d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.1/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "7c58d30249f65e7ba517b1020f902b22c9ab65fc888b28eada20ab992c37f43f"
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
