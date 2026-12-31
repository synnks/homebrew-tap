class Credenza < Formula
  desc "Local AWS credential broker for development tools"
  homepage "https://github.com/synnks/credenza"
  url "https://github.com/synnks/credenza/releases/download/v0.2.0/credenza-v0.2.0-darwin-arm64.tar.gz"
  sha256 "34689a6aeb9a7fce8e93cb37c02272e2590373868a738dfa2a3d31d83e0b97a5"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # Rewriting the install name of libmanagement_ext.dylib invalidates Oracle's signature.
  preserve_rpath

  def install
    libexec.install "credenza", "libmanagement_ext.dylib"
    bin.install_symlink libexec/"credenza"
  end

  test do
    system bin/"credenza", "serve", "--help"
  end
end
