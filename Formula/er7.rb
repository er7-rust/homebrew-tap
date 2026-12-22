class Er7 < Formula
  desc "Read, query, normalize, and fake HL7 v2 messages in the ER7 encoding"
  homepage "https://er7-rust.github.io/"
  url "https://github.com/er7-rust/er7-rust/archive/refs/tags/er7-cli-v0.1.0.tar.gz"
  sha256 "b54b8c0e4db4da8da4cfa4e00fb6be39a442f3d72d21c7ead244cfc5e5da20cc"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]
  head "https://github.com/er7-rust/er7-rust.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "er7-cli")
  end

  test do
    (testpath/"fake.hl7").write shell_output("#{bin}/er7 fake --seed 1")
    assert_equal "ADT^A01^ADT_A01", shell_output("#{bin}/er7 -q MSH-9 fake.hl7").strip
  end
end
