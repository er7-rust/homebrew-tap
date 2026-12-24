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
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "34a663e683b15c75466f9aaf4e085b65f884c139ee2dc3b1aab9b65c783742e2"
    sha256 cellar: :any_skip_relocation, big_sur:       "2b4839e0f9fdf8a0d6e43a932c104bec19fb5baf05d26445a875e981357b4f46"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "75b5b9becf41987c990e6c0e2618b23c4430ab8a2783953785a4a6f4efda0061"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7390c7e901fb462153fcb99ec45086449b6b291d02fd5c4f6f8fda708b6ad464"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.1/er7-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "ef4962bb08d663b215b8d7186cbc96bc5ea2eb37ae6a6a1bea3e243fc8faad19"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.1/er7-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "b1b24b9822e636b04567eb559a949847d9e77546488ca63c8a5dd2b3bf12d0a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.1/er7-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f5f9afc2c1c33e07ab59f3be77db7bcefd331010e1e18b2ebb7d32d1a0199a1"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.2.1/er7-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff05697466ed054a463bfd8f854c594a14305d1a00333910da1e0f989291d7b0"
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
