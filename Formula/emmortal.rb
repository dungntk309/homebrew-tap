class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.4.0"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.4.0/emmortal-0.4.0-universal-apple-darwin.tar.gz"
    sha256 "6784acc786c06a8ce1b4fa18677fa3142ee7a858fcd6469c0e9ef2b46e54ce48"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.4.0/emmortal-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c89de004a871b606a3e7e2ceacb90a3edf460749114accd26369fd6e5976f7bf"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.4.0.tar.gz"
      sha256 "05267f85821785383b6056b6019d32b8879c8af3f0f7cc7b2f6b4f8603688606"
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
