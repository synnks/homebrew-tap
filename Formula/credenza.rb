class Credenza < Formula
  desc "Local AWS credential broker for development tools"
  homepage "https://github.com/synnks/credenza"
  url "https://github.com/synnks/credenza/releases/download/v0.1.0/credenza-v0.1.0-darwin-arm64.tar.gz"
  sha256 "72be9f3261edd7385672a39981b48c12613f43c215bc9e6ff85442d632327457"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install "credenza", "libmanagement_ext.dylib"
    bin.install_symlink libexec/"credenza"
  end

  test do
    system bin/"credenza", "serve", "--help"
  end
end
