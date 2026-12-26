class Er7 < Formula
  desc "Read, query, normalize, and fake HL7 v2 messages in the ER7 encoding"
  homepage "https://er7-rust.github.io/"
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
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.2.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "778b78ef11496cf61e5cc5603a7c0a9950bded45903fc0e294a7f997ab03a30e"
    sha256 cellar: :any_skip_relocation, big_sur:       "849885982017ffc8781b6a9e02d0f82aa38974f6c51d57369b008e1987ad63ee"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b4271f6a0a7310433b9e1fca458f6a37461d87d498ff13489503e1310da30fff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "62be34021e5921027de261ff468ad12bc906aa985146a3555dc1befa678d53f9"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.2/er7-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "a94b1348e33f2fdd35ba012881e45a0e5f8e3c2cc6356ea290b28f23df08c83b"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.2/er7-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "fcc7312605bc247c6fa8b58b0153ff10dff78cf49d3bed3b697e904ff88556a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.2/er7-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "150d129e8910e923ec35125f7349b80fb8a4195fbe3468a462ad38430754c3f8"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.2/er7-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22181bd7a97d9ff1ca5ea94c267f1a9d3a8f683207c1127fe98ae63dd1993dbc"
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
