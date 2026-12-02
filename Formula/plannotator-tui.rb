class PlannotatorTui < Formula
  desc "Annotate Markdown in the terminal and send the review to your agent"
  homepage "https://github.com/plannotator/plannotator-tui"
  license "MIT"

  # Homebrew reads the version from the release URLs below.
  # sha256 values come from the SHA256SUMS asset of the matching release.
  on_macos do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.17.0/plannotator-tui-aarch64-apple-darwin"
      sha256 "80894c3c0df79a2fdae539f93373b27ae58af915de32350ded167828630a3d0b"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.17.0/plannotator-tui-x86_64-apple-darwin"
      sha256 "6b96a883cae49785d4eb53de3231a591bc6a7aa1c5001c37ea6db4bb27f5408f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.17.0/plannotator-tui-aarch64-unknown-linux-gnu"
      sha256 "3bdbc1fd55bb9188fa29586ad58418f6fae97540f30b0cbf2eeb54523addbbab"
    end

    on_intel do
      url "https://github.com/plannotator/plannotator-tui/releases/download/v0.17.0/plannotator-tui-x86_64-unknown-linux-gnu"
      sha256 "d961ca421e2d7cbcf18d6c120e580089997a76a6f6fe7cd0987f6c5e9c966335"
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
