class Gwx < Formula
  desc "Friendly git worktree manager with automatic paths, hooks and shell integration"
  homepage "https://github.com/ktakada42/gwx"
  version "2.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.4.1/gwx-v2.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "f576962532dc05a6573cf6da00e988479188b6a262e09ddd8e4cc5bfa0a3afa9"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.4.1/gwx-v2.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "4c7f9fdc34c683f44532d6583538aa8b7cc66a33feac6a2c114a4ffe52c94cc2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ktakada42/gwx/releases/download/v2.4.1/gwx-v2.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ccc043ed0341248dfdc89a3a8ca11915ea7180121b5c196926ebe4467be84a23"
    else
      url "https://github.com/ktakada42/gwx/releases/download/v2.4.1/gwx-v2.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "358dd77fcc08cd3fac07ab42851789fde4b476fd4b9e844354088002965e45b3"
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
