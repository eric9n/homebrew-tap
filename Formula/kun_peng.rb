class KunPeng < Formula
  desc "An ultra-fast, low-memory footprint and accurate taxonomy classifier for all"
  homepage "https://github.com/eric9n/Kun-peng"
  version "v0.8.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.3/kun_peng-v0.8.3-x86_64-apple-darwin"
      sha256 "2299ad2b095ead7c910159bcf2657338f523babe3fe749c601a2f1adc395f1e6"
    else
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.3/kun_peng-v0.8.3-aarch64-apple-darwin"
      sha256 "f59739bcc10778157473bf47a236ddd74479b6a099db81d6c96b9eff6af6cacc"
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

