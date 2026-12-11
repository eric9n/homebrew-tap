class KunPeng < Formula
  desc "An ultra-fast, low-memory footprint and accurate taxonomy classifier for all"
  homepage "https://github.com/eric9n/Kun-peng"
  version "v0.8.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.2/kun_peng-v0.8.2-x86_64-apple-darwin"
      sha256 "b37a860f2f1b2764b2929163fd887f26ee2e143a5e0a0628dbe7d52dd9f7ad13"
    else
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.2/kun_peng-v0.8.2-aarch64-apple-darwin"
      sha256 "4bf8e7344669c57c0b9c825b103de1e936445de4090fb0f18c4fe74bc51120cb"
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

