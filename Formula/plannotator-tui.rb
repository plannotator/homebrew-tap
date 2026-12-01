class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "37f568aab09894ff37702bd13e58db03941ae9ec0124d5c0bae938d11013ce3d"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "f2341c9a7e6f305b864e70bdec6800649c4cec6763154febe37219d95a9906f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "0d377d46793ad989f927597ed40d12231b813e22549d28a07c0afc4f7b792da7"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.15.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "93615b3efb0578aa96368fc4aa7022a824fddd48c61daa2d37702f2595fdb488"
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
