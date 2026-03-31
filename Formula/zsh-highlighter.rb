class ZshHighlighter < Formula
  desc "Minimal, ultra-fast zsh syntax highlighter written in Rust"
  homepage "https://github.com/EshginGuluzade/zsh-highlighter"
  version "0.0.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/EshginGuluzade/zsh-highlighter/releases/download/v0.0.1/zsh-highlighter-v0.0.1-aarch64-apple-darwin.tar.gz"
    sha256 "3ab016389e3578ea4c0dfbdab7e77b465cbef8f13152e499f3d12fc14191295a"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/EshginGuluzade/zsh-highlighter/releases/download/v0.0.1/zsh-highlighter-v0.0.1-x86_64-apple-darwin.tar.gz"
    sha256 "c0790a352300ed58344676fa9d96af25e69b24b5b8573a760a7919d8b116bde6"
  elsif OS.linux?
    url "https://github.com/EshginGuluzade/zsh-highlighter/releases/download/v0.0.1/zsh-highlighter-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8a31a4a4f0c76b0e4fb1d95fddf6c89250aad123dd88b3c79a82fdf856cb0d37"
  end

  def install
    bin.install "zsh-highlighter"
    (share/"zsh-highlighter").install "zsh-highlighter.zsh"
  end

  def caveats
    <<~EOS
      To activate zsh-highlighter, add the following to your ~/.zshrc:

        source "$(brew --prefix)/share/zsh-highlighter/zsh-highlighter.zsh"
    EOS
  end
end
