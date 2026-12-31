class Bloodpool < Formula
  desc "Author-authenticated, capability-audited package registry CLI for Blood"
  homepage "https://bloodpool.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.0/bloodpool-0.1.0-macos-arm64.tar.gz"
      sha256 "a8bfca2949ffde878232aa5061a46d3ead1c3199eb31a912801c2f050bb4f0ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.0/bloodpool-0.1.0-linux-arm64.tar.gz"
      sha256 "899203b369938132514a6e34b4b0700b05a901b287b369baca2717aa8b0471b4"
    end
    on_intel do
      url "https://github.com/bloodpool-dev/cli/releases/download/v0.1.0/bloodpool-0.1.0-linux-x86_64.tar.gz"
      sha256 "84201f3fcec83cbc72c341ff5f0ef0f5fa759b7fce656f5d8981978c892ff1c5"
    end
  end

  def install
    bin.install "bloodpool"
    bin.install_symlink "bloodpool" => "bp"

    generate_completions_from_executable(bin/"bloodpool", "completions")
    (bash_completion/"bp").write Utils.safe_popen_read(bin/"bloodpool", "completions", "bash", "--name", "bp")
    (zsh_completion/"_bp").write Utils.safe_popen_read(bin/"bloodpool", "completions", "zsh", "--name", "bp")
    (fish_completion/"bp.fish").write Utils.safe_popen_read(bin/"bloodpool", "completions", "fish", "--name", "bp")
  end

  test do
    assert_match "bloodpool #{version}", shell_output("#{bin}/bloodpool --version")
    assert_match "bloodpool #{version}", shell_output("#{bin}/bp --version")
    assert_match '"ok":true', shell_output("#{bin}/bloodpool name check bluet.fletcher4 --json")
  end
end
