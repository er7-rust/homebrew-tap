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
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "49e4f09a1cde794ad46c990931bf6e815f3dd8f11f38e265e328a53c2a4939cf"
    sha256 cellar: :any_skip_relocation, big_sur:       "876fe3feb6a32a359fefce9bd711e885dc86ea4958c68052549e138f2d0967b8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ad2a5e56f2c8371d70daeb71f4a0295e7da241c6077a11f014823dbab767bbff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3998fa1696abeb0476e628364d9f5f727a0a498ea592cdafb685e3445458cc87"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.1/er7-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "2c17601eca9ed046a3a419873569931b949619ca05129330c2417d18e4dee406"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.1/er7-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "b1c5fec8ec21e83a66f21aa3c1940ecdbe77c0741f285a0dd63829d989401b85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.1/er7-0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "640f698fee1f335fb142a6bd19fc43ded930f8175b85007f970616783f37d56a"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.4.1/er7-0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3cdb0af1bc113f590e3f50958d59e498042e877f6c2d162f88b58d9d000cbb48"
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
