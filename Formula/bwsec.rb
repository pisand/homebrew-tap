class Bwsec < Formula
  desc "Fetch project secrets from Bitwarden/Vaultwarden vaults via bw CLI"
  homepage "https://github.com/pisand/bwsec"
  version "0.1.0"

  if Hardware::CPU.arm? && OS.mac?
    url "https://github.com/pisand/bwsec/releases/download/v0.1.0/bwsec-v0.1.0-aarch64-apple-darwin.tar.xz"
    sha256 "9f249fc013708da699a7ef003f8cb964719e854f5d73070dbbbdbbc3f21cd956"
  elsif OS.mac?
    url "https://github.com/pisand/bwsec/releases/download/v0.1.0/bwsec-v0.1.0-x86_64-apple-darwin.tar.xz"
    sha256 "ab62cb8fdf28329a198d399e7e163f1af6c634e670104ae4aaf1e5fabe9435e0"
  elsif Hardware::CPU.arm? && OS.linux?
    url "https://github.com/pisand/bwsec/releases/download/v0.1.0/bwsec-v0.1.0-aarch64-unknown-linux-musl.tar.xz"
    sha256 "5f77013d2798fdd40ca1d962bccfd0664ec8abb81aedee5082fc8d4e672a7c07"
  else
    url "https://github.com/pisand/bwsec/releases/download/v0.1.0/bwsec-v0.1.0-x86_64-unknown-linux-musl.tar.xz"
    sha256 "acbc83cf7c10ae843b1e707acaf86cf6d6ea253ad14030d9fcb256bf3801bc98"
  end

  def install
    bin.install "bwsec"
  end

  test do
    assert_match "bwsec", shell_output("\#{bin}/bwsec --help")
  end
end
