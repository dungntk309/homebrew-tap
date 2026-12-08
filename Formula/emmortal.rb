class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.6.1"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.6.1/emmortal-0.6.1-universal-apple-darwin.tar.gz"
    sha256 "a7d6c8bef43045b285c3e16ce18c96238b1255bed0e0532aacbde4c052b8d49b"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.6.1/emmortal-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37ca1b97b0b038d4aee5afc6d033fec902974f422a47dd3d77192e07cf55f4fb"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.6.1.tar.gz"
      sha256 "eb51f645c38603a850f17e2f9cdf620c39992f1e95c93a3e173315a4ddd29cd2"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "emmortal"
    end
  end

  test do
    assert_match "emmortal #{version}", shell_output("#{bin}/emmortal --version")
  end
end
