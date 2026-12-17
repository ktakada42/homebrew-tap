class Gwx < Formula
  desc "Friendly git worktree manager with automatic paths, hooks and shell integration"
  homepage "https://github.com/ktakada42/gwx"
  version "2.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.7.0/gwx-v2.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "a3a81109008ddc54516bb0c7d4e6904a9d89300aab8b2ba0cfd1646651cc752a"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.7.0/gwx-v2.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "b4f8b03284ee92de15e5cb055d703b931ce173e73767ba376bec1118c5431e47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.7.0/gwx-v2.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5560ffc8159382571d96919cf1681e9d1891d91892fda07cd90a94ede6e59d2"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.7.0/gwx-v2.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "052d78e35aed5c59650084b8c4e3264d8938c64db8310e17509eaeb2b42cbf03"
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
