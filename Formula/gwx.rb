class Gwx < Formula
  desc "Friendly git worktree manager with automatic paths, hooks and shell integration"
  homepage "https://github.com/ktakada42/gwx"
  version "2.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.1/gwx-v2.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "0992157457b66a5e5a7ec1d04a05ae6395eea3f034cddff3c93b29d39a35854f"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.1/gwx-v2.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "7e45d97d34d12778d909c56cf00c9a4ba1f3c2b6888c05a56873934fc28b8ce0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.1/gwx-v2.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed3b7887e775597799cabe56a38953032d108a9013001839c32613b30d815faa"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.1/gwx-v2.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4201e8d93671ca21c0959578ef328f8cb3c0b0eeaf8d3bd1f8d63a7c4cc1aa31"
    end
  end

  def install
    bin.install "gwx"
    generate_completions_from_executable(bin/"gwx", "completion")
    system bin/"gwx", "man", "--out-dir", buildpath/"man"
    man1.install Dir[buildpath/"man/*.1"]
  end

  def caveats
    <<~EOS
      `gwx cd` needs a shell function to change the directory of your shell.
      Add one of these to your shell config:

        bash:  eval "$(gwx shell-init bash)"
        zsh:   eval "$(gwx shell-init zsh)"
        fish:  gwx shell-init fish | source
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gwx --version")
    assert_match "COMPLETE", shell_output("#{bin}/gwx completion zsh")
  end
end
