class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.7.1"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.7.1/emmortal-0.7.1-universal-apple-darwin.tar.gz"
    sha256 "56a5994e51191f46c698bf95e41eba30f18f38e4ba6e9e91ff6e1bbb34ed759c"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.7.1/emmortal-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d685ac5ab1b293371e4967e59b205f803ad1998975077381cbe10a3135aebae5"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.7.1.tar.gz"
      sha256 "82dd02060df6a3d6d99eab89cd90a5dfe072f03452293264480a802fd7377f8e"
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
