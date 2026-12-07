class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.1.0/emmortal-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "99d747c9af3a9348903a3151c3507552a640057dd7551c79230ac87bf916e4d1"
    end
    on_intel do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "93489feba63aebbef16dd4cb88d90aca87b1081bb0dc94cd9b2d8a84654a5c94"
      depends_on "rust" => :build
    end
  end

  on_linux do
    url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "93489feba63aebbef16dd4cb88d90aca87b1081bb0dc94cd9b2d8a84654a5c94"
    depends_on "rust" => :build
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "emmortal"
    end
  end

  test do
    assert_match "emmortal import", shell_output("#{bin}/emmortal --help")
  end
end
