# typed: false
# frozen_string_literal: true

class HledgerPriceTracker < Formula
  desc "CLI tool to get market prices for commodities"
  homepage "https://github.com/lentidas/hledger-price-tracker"
  version "0.1.19"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.19/hledger-price-tracker_Darwin_x86_64.tar.gz"
      sha256 "edb03bca5116745881c2f28b37ceeea94043bd3cdb0dd130ad1b37d9a6d42368"
    end
    if Hardware::CPU.arm?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.19/hledger-price-tracker_Darwin_arm64.tar.gz"
      sha256 "643fc41673dba83cf6b02064cf90f54565598c6622dab8081ed0cd2d44efbe89"
    end
  end

  on_linux do
    if Hardware::CPU.is_64_bit?
      if Hardware::CPU.intel?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.19/hledger-price-tracker_Linux_x86_64.tar.gz"
        sha256 "73b66b8391db972f85568f8a5a886cf218ee162c7654038c3cebccc9313f926b"
      end
      if Hardware::CPU.arm?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.19/hledger-price-tracker_Linux_arm64.tar.gz"
        sha256 "216d921553dd6f046d4eeced8af5b7f1c844d7dbd57b4485d656f3dcc29c2862"
      end
    end
  end

  def install
    bin.install "hledger-price-tracker"
  end
end
