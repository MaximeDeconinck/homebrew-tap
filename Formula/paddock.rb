class Paddock < Formula
  desc "Which LLMs fit your Apple Silicon Mac, how fast, and how to run them"
  homepage "https://github.com/MaximeDeconinck/paddock"
  version "0.3.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/MaximeDeconinck/paddock/releases/download/v0.3.0/paddock-aarch64-apple-darwin.tar.xz"
    sha256 "932b2f334c69410f20839cb5e0483b218fd552894c7f8760cf6d30d018256b26"
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "paddock"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
