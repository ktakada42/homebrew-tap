class Gwx < Formula
  desc "Friendly git worktree manager with automatic paths, hooks and shell integration"
  homepage "https://github.com/ktakada42/gwx"
  version "2.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.5.0/gwx-v2.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2673ae0f3272b8831874c7bbfdd7764abad3962e0bb358142331a48b0d75f06b"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.5.0/gwx-v2.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "0547e3c59da5040a888c5e9b9b16a0f9ce4f6d92d00d895789b4f79a27949bc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.5.0/gwx-v2.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c047eeab754c221f88c9027adfe89b9539219e4f4d41b3afe0542ae8a93136a1"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.5.0/gwx-v2.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "340abcb5e721682116d48beca625ead37dca699e1e5acfdad64363aabf7ad87a"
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
