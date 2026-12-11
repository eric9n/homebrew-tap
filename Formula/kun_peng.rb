class KunPeng < Formula
  desc "An ultra-fast, low-memory footprint and accurate taxonomy classifier for all"
  homepage "https://github.com/eric9n/Kun-peng"
  version "v0.8.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.0/kun_peng-v0.8.0-x86_64-apple-darwin"
      sha256 "2c7e9f530c32157e53556d2bc0d7dad8c4e9c760b7b9199032f3fc756c29cd8d"
    else
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.0/kun_peng-v0.8.0-aarch64-apple-darwin"
      sha256 "fe8524f05a6eeed180510f00922a7733f2e451772ba22d61d95842900d598eb7"
    end
  end

  def install
    if Hardware::CPU.intel?
      bin.install "kun_peng-#{version}-x86_64-apple-darwin" => "kun_peng"
    else
      bin.install "kun_peng-#{version}-aarch64-apple-darwin" => "kun_peng"
    end
  end

  test do
    system "#{bin}/kun_peng", "--version"
  end
end

