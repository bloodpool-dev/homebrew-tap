class Bloodpool < Formula
  desc "Author-authenticated, capability-audited package registry CLI for Blood"
  homepage "https://bloodpool.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.1/bloodpool-0.1.1-macos-arm64.tar.gz"
      sha256 "74490fa48644fa5130a40c1ac8cf08988d62fd937b13b651b0b71d2a1bbf68bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.1/bloodpool-0.1.1-linux-arm64.tar.gz"
      sha256 "538126fa6fe18d3ee939bc0079663682539d198ffc7c8dedb1bcdceb8a33123b"
    end
    on_intel do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.1/bloodpool-0.1.1-linux-x86_64.tar.gz"
      sha256 "8e4b76eaa0540531cff09aaac868da783933a5ba99137847fffbff14c4a943a9"
    end
  end

  def install
    bin.install "bloodpool"
    bin.install_symlink "bloodpool" => "bp"

    generate_completions_from_executable(bin/"bloodpool", "completions")
    generate_completions_from_executable(bin/"bloodpool", "completions", "--name", "bp", base_name: "bp")
  end

  test do
    assert_match "bloodpool #{version}", shell_output("#{bin}/bloodpool --version")
    assert_match "bloodpool #{version}", shell_output("#{bin}/bp --version")
    assert_match '"ok":true', shell_output("#{bin}/bloodpool name check bluet.fletcher4 --json")
  end
end
