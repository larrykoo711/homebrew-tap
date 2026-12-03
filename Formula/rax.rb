class Rax < Formula
  desc "Standalone CLI for Rax cloud onboarding and operations (zero Python/az CLI dependencies)"
  homepage "https://github.com/larrykoo711/rax-cli"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.0/rax-v0.9.0-darwin-arm64.tar.gz"
      sha256 "4a63afd2d36138e35ce5e920b3894df138d6c8f8e697d897d88214458884b915"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.0/rax-v0.9.0-darwin-amd64.tar.gz"
      sha256 "2bde084836f9b4c844eb6545f08462ff700dbc701654e469f5f814d139e86002"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.0/rax-v0.9.0-linux-arm64.tar.gz"
      sha256 "badf5e7e4b265e58091ad28be816b5e2db7e5cb378bb9593a5a9f41e71ea2c48"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.0/rax-v0.9.0-linux-amd64.tar.gz"
      sha256 "d47eb692f2fae435420e7e12995ba725f54ef7eede1a3694333b4f6271507bce"
    end
  end

  def install
    bin.install "rax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rax --version")
  end
end
