# typed: false
# frozen_string_literal: true

class Envdiff < Formula
  desc "CLI tool to snapshot and diff environments - helping find the differences that matter"
  homepage "https://github.com/GBerghoff/envdiff"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GBerghoff/envdiff/releases/download/v0.2.1/envdiff_0.2.1_darwin_arm64.tar.gz"
      sha256 "349288147e5a672e6da1ee24d0f9f998685f9adcf4fd3c10496e75dd3a07ca5d"
    else
      url "https://github.com/GBerghoff/envdiff/releases/download/v0.2.1/envdiff_0.2.1_darwin_amd64.tar.gz"
      sha256 "1b83d62b3e67a0f98b14868c047b6e3778f0c43a607e2399bee674c461001263"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/GBerghoff/envdiff/releases/download/v0.2.1/envdiff_0.2.1_linux_arm64.tar.gz"
      sha256 "00ef3bc913d4917f29a3f03c21877f86b9c26d467e7723c76bbd67abe4ab8060"
    else
      url "https://github.com/GBerghoff/envdiff/releases/download/v0.2.1/envdiff_0.2.1_linux_amd64.tar.gz"
      sha256 "70a7b23e39c5e8d29e817bbee5c7d80e85b8f0666e635839f61ce5acedf0b9cd"
    end
  end

  def install
    bin.install "envdiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envdiff --version")
  end
end