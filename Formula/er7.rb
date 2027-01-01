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
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3ffd197d3dfaff58b83772835ffb54d835d9c3a7a798a78c41931f472f07eadf"
    sha256 cellar: :any_skip_relocation, big_sur:       "a95c3388890074eba3611475dd2097317d13d2d2e756fc8dd565b12fd43f3961"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7276d635cf20c4775bb1fc51aa4b6f1f8497672b4354c325ccc3ad5bd9676f5b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ae39bf20a54f629fe4b3ae7613ade8a70b18dd1a3cea4916239b75ac86a5e0dd"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.0/er7-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "9dc8f800475c9b8cb992db572064b3670eb0e7a0646b0c3277f229f0f60fda67"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.0/er7-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "75ff56cd6aab1193b9d1a3387d9bac9c9e332b631a396094d433f27c19bc14ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.0/er7-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67e9f4693fa61ab8bd300bfa6761df7bbd107868715846de0c158ed8d7144c7f"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.0/er7-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3b6f63cc9f382628d6e75e8a4d2550b84781987002c5e0b68b1f2dc98b41223"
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
