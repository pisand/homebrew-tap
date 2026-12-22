class Jray < Formula
  desc "Read-only Jira Cloud CLI for people and AI agents"
  homepage "https://github.com/pisand/jray"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pisand/jray/releases/download/v0.1.0/jray-v0.1.0-aarch64-apple-darwin.tar.xz"
      sha256 "56a9c3d51f466b898d288868179d3c4be795ebc5cdd4c57fb3a7ab858343d481"
    end
    on_intel do
      url "https://github.com/pisand/jray/releases/download/v0.1.0/jray-v0.1.0-x86_64-apple-darwin.tar.xz"
      sha256 "518b8f0272f87b5d9337c10470fb3dd8f379b8cf9e8c3b322479d3cfb602466e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pisand/jray/releases/download/v0.1.0/jray-v0.1.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5ed1879d83ebe4291804d14a7ccf0d1d65f30f6aca13094fefbfb2977f777ce7"
    end
    on_intel do
      url "https://github.com/pisand/jray/releases/download/v0.1.0/jray-v0.1.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5397723b0fe4e8e31a4855704017cd9934a0cd074456b577c5f9a406bd45c715"
    end
  end

  def install
    bin.install "jray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jray --version")
  end
end
