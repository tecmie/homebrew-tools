# typed: false
# frozen_string_literal: true

class Studio < Formula
  desc "CLI, MCP stdio bridge and local UI proxy for Harmony"
  homepage "https://github.com/tecmie/homebrew-tools"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.1/studio-darwin-arm64.tar.gz"
      sha256 "4b8fed972e976af419abbaad17352fbd8425605e0efa033ec4d8c06d00ee5fa3"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.1/studio-darwin-x86_64.tar.gz"
      sha256 "9a8de6d9ffbab2ff96756b8eb220f3fd5d3377b23c5da6e27415da9f053dca9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.1/studio-linux-arm64.tar.gz"
      sha256 "dd5a8a2ca3f0cf7226d47e2d1f125310325000c68875facefd2e5fbfc9cb442e"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.1/studio-linux-x86_64.tar.gz"
      sha256 "b90e2aa30e1a550fb969bf4a85d4db06054d33c25bf7f08a1e6085a8255e85b2"
    end
  end

  def install
    bin.install "studio"
  end

  test do
    assert_match "studio", shell_output("#{bin}/studio --version")
  end
end
