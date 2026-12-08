class Emmortal < Formula
  desc "Cultivation-themed English learning game for the terminal"
  homepage "https://github.com/dungntk309/emmortal"
  version "0.7.2"
  license "MIT"

  on_macos do
    url "https://github.com/dungntk309/emmortal/releases/download/v0.7.2/emmortal-0.7.2-universal-apple-darwin.tar.gz"
    sha256 "33967b94a239a9d39cf23333821073ae7ae939c8f3f92a626f0f521c38015c7c"
  end

  on_linux do
    on_intel do
      url "https://github.com/dungntk309/emmortal/releases/download/v0.7.2/emmortal-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "609915b08658e63c2f776151bfe0241ccbc2a22aff8283a7fa46536a90a421c3"
    end
    on_arm do
      url "https://github.com/dungntk309/emmortal/archive/refs/tags/v0.7.2.tar.gz"
      sha256 "f27c79bce90a4c0733a30088b9de5104310def427f03bddfea813ce425a9c760"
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
