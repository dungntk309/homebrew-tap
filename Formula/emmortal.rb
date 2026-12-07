class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.2.0/emmortal-0.2.0-universal-apple-darwin.tar.gz"
    sha256 "c62ec92fd9455f822540643118a60cfb39f8bd665ca792ecf89edd0e5531b930"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.2.0/emmortal-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1c52da61ec77b7428bfddba78f8a49d8a65c3ac0588ab2d78f4d1ac802c2a4d"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "e013147792a1997296b39833f86149af79e6b3bd15888a68c437638e2b37992f"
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
