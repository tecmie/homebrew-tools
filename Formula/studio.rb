# typed: false
# frozen_string_literal: true

class Studio < Formula
  desc "CLI, MCP stdio bridge and local UI proxy for Harmony"
  homepage "https://github.com/tecmie/homebrew-tools"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.2/studio-darwin-arm64.tar.gz"
      sha256 "0b631fc2aed21cb06648d707f9118762e4e4b6551a350dea70ad5c48e30f7d77"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.2/studio-darwin-x86_64.tar.gz"
      sha256 "53c8c2a38b31616b12b0dff70a44cc0d5a4f3574cecfe215b899ca9a443e2661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.2/studio-linux-arm64.tar.gz"
      sha256 "5462e44208ab94f03a328133912c3bd77cb5ab35887fd092460fb62c3cf812e9"
    end

    on_intel do
      url "https://github.com/tecmie/homebrew-tools/releases/download/studio-v0.2.2/studio-linux-x86_64.tar.gz"
      sha256 "cf439485c7db896db3680abc22b2adb39e1a8742b320fe0df835524e33345630"
    end
  end

  def install
    bin.install "studio"
  end

  test do
    assert_match "studio", shell_output("#{bin}/studio --version")
  end
end
