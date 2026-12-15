class Ferment < Formula
  desc "ferment: a very fast drop-in replacement for Homebrew"
  homepage "https://github.com/racetozero/ferment"
  version "0.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.1/ferment-aarch64-apple-darwin.tar.gz"
      sha256 "43629bb0f0c6da83969ffd30a30a2eb1adc3f467bafc8a981328a6dceeb81691"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.1/ferment-x86_64-apple-darwin.tar.gz"
      sha256 "30cf4513f30fc7f0c9d6d751071fe208ee7ecac7e18116d986b22d79c60b8e5d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.1/ferment-aarch64-unknown-linux-musl.tar.gz"
      sha256 "864f2bd257595f92847c4f968d52763a8768cb14e9ee84ef84fcd7ede3515737"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.1/ferment-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0ed6334ab27b3d73d3781492f00a4dcbbcca8465839e2e5159c40604dcfbb99"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "ferment", "fm"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ferment", "fm"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ferment", "fm"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ferment", "fm"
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
