# typed: false
# frozen_string_literal: true

class HledgerPriceTracker < Formula
  desc "CLI tool to get market prices for commodities"
  homepage "https://github.com/lentidas/hledger-price-tracker"
  version "0.1.21"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.21/hledger-price-tracker_Darwin_x86_64.tar.gz"
      sha256 "b120383bcfc53b5a4872ad6a094cce8d05f1f56ebd7749d08fcf467934aa94df"
    end
    if Hardware::CPU.arm?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.21/hledger-price-tracker_Darwin_arm64.tar.gz"
      sha256 "af8ec7363aaaf442208d9adeb1e503f4f0f67c05503da9847c4bce8f4f0ab9b0"
    end
  end

  on_linux do
    if Hardware::CPU.is_64_bit?
      if Hardware::CPU.intel?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.21/hledger-price-tracker_Linux_x86_64.tar.gz"
        sha256 "c17d34b80956daeba0cf72266f7000e500b55a1d616272c58a7f8fe3b072f3b4"
      end
      if Hardware::CPU.arm?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.21/hledger-price-tracker_Linux_arm64.tar.gz"
        sha256 "5440a61cac020fe4d861cdd515345f0204691f9e1b12aa524c99ab2b6121aad5"
      end
    end
  end

  def install
    bin.install "hledger-price-tracker"
  end
end
