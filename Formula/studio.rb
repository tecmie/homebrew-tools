# typed: false
# frozen_string_literal: true

class Studio < Formula
  desc "CLI, MCP stdio bridge and local UI proxy for Harmony"
  homepage "https://github.com/tecmie/homebrew-tools"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.1.0/studio-darwin-arm64.tar.gz"
      sha256 "07314e0c393bb0b5893f94e4c52a715936f48e58e1b3130db820166d3f467ef5"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.1.0/studio-darwin-x86_64.tar.gz"
      sha256 "767b4aa9957040c9d4334054ffcc777429b29ab1c443b86aa2d0fd29a45dbc8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.1.0/studio-linux-arm64.tar.gz"
      sha256 "eaab4b6c747ae63768760b80d61de8f44a3ef4923789331775ab9a3325974f6b"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.1.0/studio-linux-x86_64.tar.gz"
      sha256 "daa232568ccb13310fcb4ab333e40d0860e05c778b7073a745102d5e1cdc8bd3"
    end
  end

  def install
    bin.install "studio"
  end

  test do
    assert_match "studio", shell_output("#{bin}/studio --version")
  end
end
