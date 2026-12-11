class KunPeng < Formula
  desc "An ultra-fast, low-memory footprint and accurate taxonomy classifier for all"
  homepage "https://github.com/eric9n/Kun-peng"
  version "v0.8.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.1/kun_peng-v0.8.1-x86_64-apple-darwin"
      sha256 "7dab457cc990df925c9e5b8735193f901a35e42ae64414dcdc9f0885a1116cea"
    else
      url "https://github.com/eric9n/Kun-peng/releases/download/v0.8.1/kun_peng-v0.8.1-aarch64-apple-darwin"
      sha256 "d60122f35123abae9f6ff98c43c1a39cdcf2fcb7b3612bf1c581737123ced728"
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

