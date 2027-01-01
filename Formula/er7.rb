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
    root_url "https://github.com/er7-rust/homebrew-tap/releases/download/er7-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6919021f2a6bbc951d88cde29d8628e0b311b263983265c43a8adbe60a35abf1"
    sha256 cellar: :any_skip_relocation, big_sur:       "45a0c6222aad895deda4f23f9a879329c2a1ce7b66ad705b318cc91b04c6a5af"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4111ebe8984c1a7f5d4212c9bf632d034c3d4398d3947586098fcc832e2f6fb0"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d632c2e645564d70952a6e178bbec0b7163408e376b1d350f24159a5b25e1c05"
  end

  on_macos do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.3.0/er7-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "ed43229c4773a11224ed9250d26421be4271a64d7bf6ffe31954785dfe4b0c6f"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.3.0/er7-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b259c1b05c750dcd4349d61835396527eb2683b57938fd56ad54f013ba4fcba9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.3.0/er7-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3849438a7c9754d28e2a19c468d696c28ac4cb0eacdfc64ad893026ae8bc49f"
    end
    on_intel do
      url "https://github.com/er7-rust/er7-rust/releases/download/er7-cli-v0.3.0/er7-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "586479b3de4f2958b04ae8d297ec8ac6ff9a0c5b3a812bb0b7683cbc6cca6f94"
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
