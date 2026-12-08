class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.6.0"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.6.0/emmortal-0.6.0-universal-apple-darwin.tar.gz"
    sha256 "dd1a30e143c00e11660ce6e48e23b2c8055b503e601201263c3485af5d886e73"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.6.0/emmortal-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87ebbe503661d3249e271585f03dfd081ace0a35206db0b2a7e77ff195af82fa"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.6.0.tar.gz"
      sha256 "f9b08ba064f4cb5581b5679dfd242c0abf735b025fa0acfe460220bfa644d574"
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
