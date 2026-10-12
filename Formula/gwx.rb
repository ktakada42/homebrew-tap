class Gwx < Formula
  desc "Friendly git worktree manager with automatic paths, hooks and shell integration"
  homepage "https://github.com/ktakada42/gwx"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.0/gwx-v2.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2ca401986a0e9d3e71f2102d2df3fa72e6ab44aacc22cf8bde5debb50ce0ba3"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.0/gwx-v2.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "8b80246041b06db88e20e2e9ed6b3da14e0af25df6d8923b7c0b0ed39e599d54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.0/gwx-v2.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b21b7efc98471fa3dffbdcf2af0e92fdfcef30110d80bdeeb85787ceafc0dabf"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.6.0/gwx-v2.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ba74752931a3565c4b527cbb8da407e332ea975a42296d75231825ccd43ac42"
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
