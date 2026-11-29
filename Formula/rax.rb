class Rax < Formula
  desc "Standalone CLI for Rax cloud onboarding and operations (zero Python/az CLI dependencies)"
  homepage "https://github.com/larrykoo711/rax-cli"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.0/rax-v0.8.0-darwin-arm64.tar.gz"
      sha256 "720858fd4f729710702f4cbbf1c9e40b45cfaa7e9fdcbdfbc5b8c44afff7ec52"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.0/rax-v0.8.0-darwin-amd64.tar.gz"
      sha256 "14e1e9a6c7faf67a8915e40b4e5f4f4b898d95eb3c497b9d9ad00e704edf7690"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.0/rax-v0.8.0-linux-arm64.tar.gz"
      sha256 "efb7881d643e1cc895b1ebcfcd69e4237ca97afe19ea4f72893cc9dd19c96dd1"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.0/rax-v0.8.0-linux-amd64.tar.gz"
      sha256 "90fc63c593c16e01bd4b6c7cdec9b2824578492206b9d314fc2bd1c5378e4162"
    end
  end

  def install
    bin.install "rax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rax --version")
  end
end
