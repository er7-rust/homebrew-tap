class Er7 < Formula
  desc "Read, query, normalize, and fake HL7 v2 messages in the ER7 encoding"
  homepage "https://er7-rust.github.io/"
  version "0.2.0"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f7a1aeb4397023f404e67d2eab6a5076fd9c673bac7987f0a4c8a60d55551acc"
    sha256 cellar: :any_skip_relocation, big_sur:       "dd2b4ff638f57557059c68e01af57b75f52aa93376fc7b8b34b63a74b2de7521"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4296156dec41a229638671e7b703bc2bc5c36599c5874df47e554c27fab26753"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "de3a4c783bfcf4def0371fcfa32e34d5ef82d23e249008a70091a5c2ffd48c4a"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.0/er7-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "1aecaf3991105316d1b2db335324a5bfe8256db819983cb3d21fa47c5ea988e3"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.0/er7-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "371687eb5a094b53a5ca437409e8854462aba81fb4ca010118d3aae1f0ed96db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.0/er7-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03a0ffe67928196a7638bffa457b7a825fc7cce18f4080d33de2d59638af51ff"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.0/er7-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "edbb12f3140f6fedd8d835bf6336ab0eb7761b0dcf63548e0336dd6ba66c6c85"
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
