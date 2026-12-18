class Ferment < Formula
  desc "ferment: a very fast drop-in replacement for Homebrew"
  homepage "https://github.com/racetozero/ferment"
  version "0.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.2/ferment-aarch64-apple-darwin.tar.gz"
      sha256 "282cf3517a8e1a681a870bdfd4e2f75fb655ca011f9cd08dff3f92d1c939ca80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.2/ferment-x86_64-apple-darwin.tar.gz"
      sha256 "cf309da08d7f36d1e005eb539fda1428315f5fd7480ca48d51938aeb24afcd19"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.2/ferment-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7b35300891f0f65557ce882d09808272927a6f6d702c515400b6c60a292961f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/ferment/releases/download/v0.0.2/ferment-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d343bb9d114ee9c495f8eb86dd82f57b803971220d9c05401fe40ebff5172e36"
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
