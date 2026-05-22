# typed: false
# frozen_string_literal: true

class HledgerPriceTracker < Formula
  desc "CLI tool to get market prices for commodities"
  homepage "https://github.com/lentidas/hledger-price-tracker"
  version "0.1.18"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.18/hledger-price-tracker_Darwin_x86_64.tar.gz"
      sha256 "eb394372ab3fde4283f1e3349c9160e67dc99bccde9d437c7d3a54c1b3765e76"
    end
    if Hardware::CPU.arm?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.18/hledger-price-tracker_Darwin_arm64.tar.gz"
      sha256 "42c4125a1cee374e7de4ee5da676f1d7473f97c0ff4891cff17203ec68715729"
    end
  end

  on_linux do
    if Hardware::CPU.is_64_bit?
      if Hardware::CPU.intel?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.18/hledger-price-tracker_Linux_x86_64.tar.gz"
        sha256 "81fbe9133c10283a1133c66d6c56c33b7725434159b56e0530e78e1a55b10c01"
      end
      if Hardware::CPU.arm?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.18/hledger-price-tracker_Linux_arm64.tar.gz"
        sha256 "2a5bc9999514b90c657b6801a4bccba13b76c0ebb92433b8c31494d22fe972b2"
      end
    end
  end

  def install
    bin.install "hledger-price-tracker"
  end
end
