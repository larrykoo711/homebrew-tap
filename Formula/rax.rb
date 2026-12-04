class Rax < Formula
  desc "Standalone CLI for Rax cloud onboarding and operations (zero Python/az CLI dependencies)"
  homepage "https://github.com/larrykoo711/rax-cli"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.1/rax-v0.9.1-darwin-arm64.tar.gz"
      sha256 "0aa760610faa7cc4b7484f4487a59432ded128252e5c7754049cb0dbe04f0443"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.1/rax-v0.9.1-darwin-amd64.tar.gz"
      sha256 "753649bf9b7e6b99fa0c9456c2e84e0e77752f10d03a4249d29097e9264bc31e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.1/rax-v0.9.1-linux-arm64.tar.gz"
      sha256 "f0f83abfe794c19ba19a3072359c6678e66145736fb83756aa86cb1ca73e42a6"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.9.1/rax-v0.9.1-linux-amd64.tar.gz"
      sha256 "5cc083b58461461e6177f81bbb4cd259ed56465362599d1fea99ebf5008e82c2"
    end
  end

  def install
    bin.install "rax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rax --version")
  end
end
