class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.5.0"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.5.0/emmortal-0.5.0-universal-apple-darwin.tar.gz"
    sha256 "d0492578bb3593327bf9a8dbf81840cc069806e7cc14e26128f69ebbd0919098"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.5.0/emmortal-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6a74688b979f6730a54ec642d99ea8c6eb2a608439c599b6d3d80a231a869f0"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "dc377a5d766d8936bd7625d86556b8582f0546e24f0f7ead0ce1c4adcc7f4917"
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
