class Er7 < Formula
  desc "Read, query, normalize, and fake HL7 v2 messages in the ER7 encoding"
  homepage "https://er7-rust.github.io/"
  version "0.1.0"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.1.0/er7-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d2c95fa2f12e13982656af6756e31ca75fe371c8d226ec993ef25a25dfc18673"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.1.0/er7-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "86674658769eb8119f838798de67319ceb50a8e25ac7088d707d7631f505de91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.1.0/er7-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2f4ca0985d5d5dd0afeb1123256d9a65b0b9814e4cc533b964f343d0885ed04"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.1.0/er7-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09e4d15847d6149c8d2f30eb6cabe8b87307c3fa3d1473ad09737d066c42d609"
    end
  end

  def install
    bin.install "er7"
  end

  test do
    (testpath/"fake.hl7").write shell_output("#{bin}/er7 fake --seed 1")
    assert_equal "ADT^A01^ADT_A01", shell_output("#{bin}/er7 -q MSH-9 fake.hl7").strip
  end
end
