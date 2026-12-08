class Scent < Formula
  desc "scent: find every host, IP and port a process, pod or workload reaches (or fails to reach), and hand the firewall team an allowlist"
  homepage "https://github.com/racetozero/scent"
  version "0.0.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/scent/releases/download/v0.0.3/scent-aarch64-apple-darwin.tar.gz"
      sha256 "52e5647192771ee83a3233fbe130179d4fa13f364ec34a6d2b752384efb2001e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/scent/releases/download/v0.0.3/scent-x86_64-apple-darwin.tar.gz"
      sha256 "46412566a755475ee81a6f596b8170239c8fc7db31dd105ed9ed478d83e47b09"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/racetozero/scent/releases/download/v0.0.3/scent-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ca6d03a95cc1a9aa68f89f92291fa3b9fb8602fd60c03b3193c692d50c95c30"
    end
    if Hardware::CPU.intel?
      url "https://github.com/racetozero/scent/releases/download/v0.0.3/scent-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c07d7affe9a0c15fcf02460cfaa937b3b80258f9181f6e56d2c49c502a3bf199"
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
