class Rax < Formula
  desc "Standalone CLI for Rax cloud onboarding and operations (zero Python/az CLI dependencies)"
  homepage "https://github.com/larrykoo711/rax-cli"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.1/rax-v0.8.1-darwin-arm64.tar.gz"
      sha256 "0cd48764585870e9b61ede42fc95b297a178ea5a86d4c1380701b0cd927d3b67"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.1/rax-v0.8.1-darwin-amd64.tar.gz"
      sha256 "eb39c769719dd9993185795c77bc494c8e4964c9a648e3d1a0cc0dea3586a4da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.1/rax-v0.8.1-linux-arm64.tar.gz"
      sha256 "2dd2f0a105adbba56dbfa3124e9b359c7f3494212e5612869d809a0c8c226f4c"
    else
      url "https://github.com/larrykoo711/rax-cli/releases/download/v0.8.1/rax-v0.8.1-linux-amd64.tar.gz"
      sha256 "769cd69b26998c068e6ced97307f30048948057c7a883810b2d5a8e2056c3d8e"
    end
  end

  def install
    bin.install "rax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rax --version")
  end
end
