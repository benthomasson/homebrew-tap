class Reasons < Formula
  desc "Truth Maintenance System for managing justified beliefs with dependency tracking"
  homepage "https://github.com/benthomasson/reasons-rust"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/benthomasson/reasons-rust/releases/download/v0.1.0/reasons-aarch64-apple-darwin.tar.gz"
      sha256 "e273586c666566f13d23da8ed5e46ee59f7f0091be9dc8b08b7da8a66463a99b"
    else
      url "https://github.com/benthomasson/reasons-rust/releases/download/v0.1.0/reasons-x86_64-apple-darwin.tar.gz"
      sha256 "c9c8552c63c16f723402aac7857c4e5268668941142c89642316f1a1bede7e70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/benthomasson/reasons-rust/releases/download/v0.1.0/reasons-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbcc165645e1c3185f934563f0abfb6a95283bed81383ce9498dce525cc65341"
    else
      url "https://github.com/benthomasson/reasons-rust/releases/download/v0.1.0/reasons-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f634bb7833115865a57a529149c40df65a20bae6c1901ad88a37a467912bcc1"
    end
  end

  def install
    bin.install "reasons"
  end

  test do
    system bin/"reasons", "init"
    system bin/"reasons", "add", "test-node", "A test belief"
    assert_match "test-node", shell_output("#{bin}/reasons list")
  end
end
