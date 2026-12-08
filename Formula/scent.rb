class Scent < Formula
  desc "scent: find every host, IP and port a process, pod or workload reaches (or fails to reach), and hand the firewall team an allowlist"
  homepage "https://github.com/racetozero/scent"
  version "0.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/scent/releases/download/v0.0.1/scent-aarch64-apple-darwin.tar.gz"
      sha256 "f8df333592a948f88bd6c8bbf5ec8b6d57c5638484dc2ad1cf2f4ca5f204296b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/scent/releases/download/v0.0.1/scent-x86_64-apple-darwin.tar.gz"
      sha256 "43d38bc2c7d1004294fa44ccbd10848f42570ec3f94f134cb6385963398065dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/scent/releases/download/v0.0.1/scent-aarch64-unknown-linux-musl.tar.gz"
      sha256 "515ab95036fadaf547bca3a8e50d72cc51e286a2c3363abd08a9d0736419aa25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/scent/releases/download/v0.0.1/scent-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c65c5c61b9c7b10c62673a61f78fe40811b3bd4492672beeebb60147e063d6b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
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
      bin.install "scent"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "scent"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "scent"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "scent"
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
