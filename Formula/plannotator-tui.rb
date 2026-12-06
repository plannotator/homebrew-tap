class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.20.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "408fde80ffdb15d68b21d46ed7996ea08447bd65d758eb3f31b72d6dd6998291"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.20.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "a20c1efb0ce1f07b3b1ffb2aa11e74dc164539141f69d13889d40656a389e0e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.20.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "3e859417af70bd259d5919d376fbfa36260b915734458b826cb9cb3a9daca31b"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.20.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "696061e032b80edf2a4c47835892d60cc168e574fe961a0382e5fe22f752cf09"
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
