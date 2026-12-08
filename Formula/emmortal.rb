class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.7.0"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.7.0/emmortal-0.7.0-universal-apple-darwin.tar.gz"
    sha256 "e44d7928681a0e65a2734b494df1ff72ec9ccc6928f607ac5ff3cace8b563cf2"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.7.0/emmortal-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71492e3325a9760d3532f5b620d3a50e46bbf01052015b7cc6621b56b57192b5"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.7.0.tar.gz"
      sha256 "000a3444a85b3bde6220f22e3e5890e084fc41cb1ec9aa6d1d32fe4ecd1ecb6c"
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
