# typed: false
# frozen_string_literal: true

class HledgerPriceTracker < Formula
  desc "CLI tool to get market prices for commodities"
  homepage "https://github.com/lentidas/hledger-price-tracker"
  version "0.1.20"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.20/hledger-price-tracker_Darwin_x86_64.tar.gz"
      sha256 "8ed48f1fd2b9281a070865b475bb0cd8ff4a91043c17bbb52b27dcd53adda13c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.20/hledger-price-tracker_Darwin_arm64.tar.gz"
      sha256 "c36189c1c5d956bf80b083f935f28d8dcbb688543e2063fc5bf953419884e654"
    end
  end

  on_linux do
    if Hardware::CPU.is_64_bit?
      if Hardware::CPU.intel?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.20/hledger-price-tracker_Linux_x86_64.tar.gz"
        sha256 "648333ec3773b427cbd0c5f6039c6bbc4019a9c72f58df0c239921f7096f1a54"
      end
      if Hardware::CPU.arm?
        url "https://github.com/lentidas/hledger-price-tracker/releases/download/v0.1.20/hledger-price-tracker_Linux_arm64.tar.gz"
        sha256 "34d58117946a5d825464c18a8f6a7a1ca4397f313a12b0b63395836d2e9d70e7"
      end
    end
  end

  def install
    bin.install "hledger-price-tracker"
  end
end
